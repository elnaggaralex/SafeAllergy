import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_pollen_forecast.dart';

// Events
abstract class PollenEvent extends Equatable {
  const PollenEvent();

  @override
  List<Object?> get props => [];
}

class FetchPollenForecastEvent extends PollenEvent {
  final double? latitude;
  final double? longitude;
  final String languageCode;

  const FetchPollenForecastEvent({
    this.latitude,
    this.longitude,
    this.languageCode = 'en',
  });

  @override
  List<Object?> get props => [latitude, longitude, languageCode];
}

// States
abstract class PollenState extends Equatable {
  const PollenState();

  @override
  List<Object?> get props => [];
}

class PollenInitial extends PollenState {}

class PollenLoading extends PollenState {}

class PollenLoaded extends PollenState {
  final PollenForecast forecast;

  const PollenLoaded(this.forecast);

  @override
  List<Object?> get props => [forecast];
}

class PollenError extends PollenState {
  final String message;

  const PollenError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class PollenBloc extends Bloc<PollenEvent, PollenState> {
  final GetPollenForecast getPollenForecast;

  PollenBloc({required this.getPollenForecast}) : super(PollenInitial()) {
    on<FetchPollenForecastEvent>(_onFetchPollenForecast);
  }

  Future<void> _onFetchPollenForecast(
    FetchPollenForecastEvent event,
    Emitter<PollenState> emit,
  ) async {
    emit(PollenLoading());
    final result = await getPollenForecast(
      GetPollenParams(
        latitude: event.latitude,
        longitude: event.longitude,
        languageCode: event.languageCode,
      ),
    );

    result.fold(
      (failure) => emit(PollenError(failure.message)),
      (forecast) => emit(PollenLoaded(forecast)),
    );
  }
}
