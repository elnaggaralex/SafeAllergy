import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:safe_allergy/core/error/failures.dart';
import 'package:safe_allergy/core/usecases/usecase.dart';
import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';
import 'package:safe_allergy/features/home/domain/repositories/pollen_repository.dart';

class GetPollenForecast implements UseCase<PollenForecast, GetPollenParams> {
  final PollenRepository repository;

  GetPollenForecast(this.repository);

  @override
  Future<Either<Failure, PollenForecast>> call(GetPollenParams params) async {
    return await repository.getPollenForecast(
      latitude: params.latitude,
      longitude: params.longitude,
      languageCode: params.languageCode,
    );
  }
}

class GetPollenParams extends Equatable {
  final double? latitude;
  final double? longitude;
  final String languageCode;

  const GetPollenParams({
    this.latitude,
    this.longitude,
    this.languageCode = 'en',
  });

  @override
  List<Object?> get props => [latitude, longitude, languageCode];
}
