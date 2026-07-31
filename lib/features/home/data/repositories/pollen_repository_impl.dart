import 'package:dartz/dartz.dart';
import 'package:safe_allergy/core/constants/api_constants.dart';
import 'package:safe_allergy/core/error/failures.dart';
import 'package:safe_allergy/features/home/data/datasources/pollen_remote_data_source.dart';
import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';
import 'package:safe_allergy/features/home/domain/repositories/pollen_repository.dart';

class PollenRepositoryImpl implements PollenRepository {
  final PollenRemoteDataSource remoteDataSource;

  PollenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PollenForecast>> getPollenForecast({
    double? latitude,
    double? longitude,
    required String languageCode,
  }) async {
    try {
      final lat = latitude ?? ApiConstants.defaultLatitude;
      final lng = longitude ?? ApiConstants.defaultLongitude;

      final forecast = await remoteDataSource.getPollenForecast(
        latitude: lat,
        longitude: lng,
        languageCode: languageCode,
      );
      return Right(forecast);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
