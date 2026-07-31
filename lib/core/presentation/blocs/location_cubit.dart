import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:safe_allergy/core/services/location_service.dart';
import 'package:safe_allergy/core/presentation/blocs/location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationService locationService;

  // Default fallback coordinates (Cairo, Egypt)
  static const double defaultLatitude = 30.0444;
  static const double defaultLongitude = 31.2357;

  LocationCubit({required this.locationService}) : super(LocationInitial());

  Future<void> fetchUserLocation({String locale = 'en', bool fallbackOnDenied = true}) async {
    emit(LocationLoading());
    try {
      final isEnabled = await locationService.isLocationServiceEnabled();
      if (!isEnabled) {
        if (fallbackOnDenied) {
          final cityName = await locationService.getCityName(defaultLatitude, defaultLongitude, locale: locale);
          emit(LocationLoaded(
            latitude: defaultLatitude,
            longitude: defaultLongitude,
            cityName: cityName ?? 'Cairo',
            isFallback: true,
          ));
        } else {
          emit(LocationDisabled());
        }
        return;
      }

      LocationPermission permission = await locationService.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await locationService.requestPermission();
      }

      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        if (fallbackOnDenied) {
          final cityName = await locationService.getCityName(defaultLatitude, defaultLongitude, locale: locale);
          emit(LocationLoaded(
            latitude: defaultLatitude,
            longitude: defaultLongitude,
            cityName: cityName ?? 'Cairo',
            isFallback: true,
          ));
        } else {
          emit(LocationPermissionDenied());
        }
        return;
      }

      final position = await locationService.getCurrentPosition();
      if (position != null) {
        final cityName = await locationService.getCityName(position.latitude, position.longitude, locale: locale);
        emit(LocationLoaded(
          latitude: position.latitude,
          longitude: position.longitude,
          cityName: cityName,
          isFallback: false,
        ));
      } else {
        // Fallback if location fix fails
        final cityName = await locationService.getCityName(defaultLatitude, defaultLongitude, locale: locale);
        emit(LocationLoaded(
          latitude: defaultLatitude,
          longitude: defaultLongitude,
          cityName: cityName ?? 'Cairo',
          isFallback: true,
        ));
      }
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }

  double calculateDistanceToStore({
    required double storeLatitude,
    required double storeLongitude,
  }) {
    final currentState = state;
    double currentLat = defaultLatitude;
    double currentLng = defaultLongitude;

    if (currentState is LocationLoaded) {
      currentLat = currentState.latitude;
      currentLng = currentState.longitude;
    }

    return locationService.calculateDistanceInKm(
      startLatitude: currentLat,
      startLongitude: currentLng,
      endLatitude: storeLatitude,
      endLongitude: storeLongitude,
    );
  }
}
