import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:safe_allergy/features/home/data/datasources/pollen_remote_data_source.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late PollenRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUpAll(() {
    registerFallbackValue(Uri.parse('https://pollen.googleapis.com'));
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = PollenRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('PollenRemoteDataSource', () {
    const tLatitude = 29.9765;
    const tLongitude = 31.1313;
    const tLanguageCode = 'en';

    const tSampleJsonResponse = '''
    {
      "regionCode": "EG",
      "dailyInfo": [
        {
          "date": {"year": 2026, "month": 8, "day": 1},
          "pollenTypeInfo": [
            {
              "code": "GRASS",
              "displayName": "Grass Pollen",
              "inSeason": true,
              "indexInfo": {
                "code": "UPI",
                "displayName": "Universal Pollen Index",
                "value": 4,
                "category": "HIGH"
              },
              "healthRecommendations": [
                "Keep windows closed.",
                "Wear sunglasses."
              ]
            }
          ],
          "plantInfo": [
            {
              "code": "OLIVE",
              "displayName": "Olive Tree",
              "inSeason": true,
              "indexInfo": {
                "value": 3,
                "category": "MODERATE"
              }
            }
          ]
        }
      ]
    }
    ''';

    test('should parse valid Google Pollen API response correctly', () async {
      when(() => mockHttpClient.get(any())).thenAnswer(
        (_) async => http.Response(tSampleJsonResponse, 200),
      );

      final result = await dataSource.getPollenForecast(
        latitude: tLatitude,
        longitude: tLongitude,
        languageCode: tLanguageCode,
      );

      expect(result.regionCode, 'EG');
      expect(result.pollenTypes.length, 1);
      expect(result.pollenTypes.first.code, 'GRASS');
      expect(result.pollenTypes.first.indexValue, 4);
      expect(result.pollenTypes.first.category, 'HIGH');
      expect(result.pollenTypes.first.healthRecommendations.length, 2);
      expect(result.plants.length, 1);
      expect(result.plants.first.code, 'OLIVE');
    });

    test('should return fallback data when HTTP response status is not 200', () async {
      when(() => mockHttpClient.get(any())).thenAnswer(
        (_) async => http.Response('Forbidden', 403),
      );

      final result = await dataSource.getPollenForecast(
        latitude: tLatitude,
        longitude: tLongitude,
        languageCode: tLanguageCode,
      );

      expect(result.pollenTypes.isNotEmpty, isTrue);
      expect(result.regionCode, 'EG');
    });
  });
}
