import 'package:dartz/dartz.dart';
import 'package:safe_allergy/core/error/failures.dart';
import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';

abstract class PollenRepository {
  Future<Either<Failure, PollenForecast>> getPollenForecast({
    double? latitude,
    double? longitude,
    required String languageCode,
  });
}
