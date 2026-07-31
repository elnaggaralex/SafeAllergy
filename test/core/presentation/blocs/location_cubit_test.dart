import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:geolocator/geolocator.dart';
import 'package:safe_allergy/core/services/location_service.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';
import 'package:safe_allergy/core/presentation/blocs/location_state.dart';

class MockLocationService extends Mock implements LocationService {}

void main() {
  late LocationCubit locationCubit;
  late MockLocationService mockLocationService;

  setUp(() {
    mockLocationService = MockLocationService();
    locationCubit = LocationCubit(locationService: mockLocationService);
  });

  tearDown(() {
    locationCubit.close();
  });

  test('initial state is LocationInitial', () {
    expect(locationCubit.state, equals(LocationInitial()));
  });

  group('fetchUserLocation', () {
    const tLatitude = 30.0444;
    const tLongitude = 31.2357;
    const tCityName = 'Cairo';

    final tPosition = Position(
      latitude: tLatitude,
      longitude: tLongitude,
      timestamp: DateTime.now(),
      accuracy: 10,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );

    blocTest<LocationCubit, LocationState>(
      'emits [LocationLoading, LocationLoaded] when position is retrieved successfully',
      build: () {
        when(() => mockLocationService.isLocationServiceEnabled())
            .thenAnswer((_) async => true);
        when(() => mockLocationService.checkPermission())
            .thenAnswer((_) async => LocationPermission.whileInUse);
        when(() => mockLocationService.getCurrentPosition())
            .thenAnswer((_) async => tPosition);
        when(() => mockLocationService.getCityName(tLatitude, tLongitude, locale: 'en'))
            .thenAnswer((_) async => tCityName);
        return locationCubit;
      },
      act: (cubit) => cubit.fetchUserLocation(locale: 'en'),
      expect: () => [
        LocationLoading(),
        const LocationLoaded(
          latitude: tLatitude,
          longitude: tLongitude,
          cityName: tCityName,
          isFallback: false,
        ),
      ],
    );

    blocTest<LocationCubit, LocationState>(
      'emits fallback LocationLoaded when permission is denied and fallbackOnDenied is true',
      build: () {
        when(() => mockLocationService.isLocationServiceEnabled())
            .thenAnswer((_) async => true);
        when(() => mockLocationService.checkPermission())
            .thenAnswer((_) async => LocationPermission.denied);
        when(() => mockLocationService.requestPermission())
            .thenAnswer((_) async => LocationPermission.denied);
        when(() => mockLocationService.getCityName(
              LocationCubit.defaultLatitude,
              LocationCubit.defaultLongitude,
              locale: 'en',
            )).thenAnswer((_) async => tCityName);
        return locationCubit;
      },
      act: (cubit) => cubit.fetchUserLocation(locale: 'en', fallbackOnDenied: true),
      expect: () => [
        LocationLoading(),
        const LocationLoaded(
          latitude: LocationCubit.defaultLatitude,
          longitude: LocationCubit.defaultLongitude,
          cityName: tCityName,
          isFallback: true,
        ),
      ],
    );

    blocTest<LocationCubit, LocationState>(
      'emits LocationPermissionDenied when permission is denied and fallbackOnDenied is false',
      build: () {
        when(() => mockLocationService.isLocationServiceEnabled())
            .thenAnswer((_) async => true);
        when(() => mockLocationService.checkPermission())
            .thenAnswer((_) async => LocationPermission.denied);
        when(() => mockLocationService.requestPermission())
            .thenAnswer((_) async => LocationPermission.denied);
        return locationCubit;
      },
      act: (cubit) => cubit.fetchUserLocation(locale: 'en', fallbackOnDenied: false),
      expect: () => [
        LocationLoading(),
        LocationPermissionDenied(),
      ],
    );
  });

  group('calculateDistanceToStore', () {
    test('uses location service to calculate distance', () {
      when(() => mockLocationService.calculateDistanceInKm(
            startLatitude: LocationCubit.defaultLatitude,
            startLongitude: LocationCubit.defaultLongitude,
            endLatitude: 30.1,
            endLongitude: 31.3,
          )).thenReturn(12.5);

      final distance = locationCubit.calculateDistanceToStore(
        storeLatitude: 30.1,
        storeLongitude: 31.3,
      );

      expect(distance, equals(12.5));
      verify(() => mockLocationService.calculateDistanceInKm(
            startLatitude: LocationCubit.defaultLatitude,
            startLongitude: LocationCubit.defaultLongitude,
            endLatitude: 30.1,
            endLongitude: 31.3,
          )).called(1);
    });
  });
}
