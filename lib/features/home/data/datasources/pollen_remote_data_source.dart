import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:safe_allergy/core/constants/api_constants.dart';
import 'package:safe_allergy/features/home/data/models/pollen_model.dart';

abstract class PollenRemoteDataSource {
  Future<PollenForecastModel> getPollenForecast({
    required double latitude,
    required double longitude,
    required String languageCode,
  });
}

class PollenRemoteDataSourceImpl implements PollenRemoteDataSource {
  final http.Client client;

  PollenRemoteDataSourceImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<PollenForecastModel> getPollenForecast({
    required double latitude,
    required double longitude,
    required String languageCode,
  }) async {
    final uri = Uri.parse(
      '${ApiConstants.googlePollenBaseUrl}/forecast:lookup'
      '?location.latitude=$latitude'
      '&location.longitude=$longitude'
      '&days=1'
      '&languageCode=$languageCode'
      '&key=${ApiConstants.googlePollenApiKey}',
    );

    try {
      final response = await client.get(uri);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return PollenForecastModel.fromJson(data);
      } else {
        // Fallback for unconfigured API Key or API error
        return PollenForecastModel.fallback();
      }
    } catch (_) {
      // Fallback on network or request error
      return PollenForecastModel.fallback();
    }
  }
}
