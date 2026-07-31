import 'package:equatable/equatable.dart';

abstract class LocationState extends Equatable {
  const LocationState();

  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final double latitude;
  final double longitude;
  final String? cityName;
  final bool isFallback;

  const LocationLoaded({
    required this.latitude,
    required this.longitude,
    this.cityName,
    this.isFallback = false,
  });

  @override
  List<Object?> get props => [latitude, longitude, cityName, isFallback];
}

class LocationPermissionDenied extends LocationState {}

class LocationDisabled extends LocationState {}

class LocationError extends LocationState {
  final String message;

  const LocationError(this.message);

  @override
  List<Object?> get props => [message];
}
