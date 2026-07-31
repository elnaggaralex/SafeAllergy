import 'package:safe_allergy/features/home/domain/entities/pollen_forecast.dart';

class PollenTypeInfoModel extends PollenTypeInfo {
  const PollenTypeInfoModel({
    required super.code,
    required super.displayName,
    required super.inSeason,
    required super.indexValue,
    required super.category,
    required super.healthRecommendations,
  });

  factory PollenTypeInfoModel.fromJson(Map<String, dynamic> json) {
    final indexInfo = json['indexInfo'] as Map<String, dynamic>? ?? {};
    final recs = (json['healthRecommendations'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    return PollenTypeInfoModel(
      code: json['code'] as String? ?? 'UNKNOWN',
      displayName: json['displayName'] as String? ?? '',
      inSeason: json['inSeason'] as bool? ?? false,
      indexValue: indexInfo['value'] as int? ?? 1,
      category: indexInfo['category'] as String? ?? 'LOW',
      healthRecommendations: recs,
    );
  }
}

class PlantInfoModel extends PlantInfo {
  const PlantInfoModel({
    required super.code,
    required super.displayName,
    required super.inSeason,
    required super.indexValue,
    required super.category,
  });

  factory PlantInfoModel.fromJson(Map<String, dynamic> json) {
    final indexInfo = json['indexInfo'] as Map<String, dynamic>? ?? {};
    return PlantInfoModel(
      code: json['code'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      inSeason: json['inSeason'] as bool? ?? false,
      indexValue: indexInfo['value'] as int? ?? 1,
      category: indexInfo['category'] as String? ?? 'LOW',
    );
  }
}

class PollenForecastModel extends PollenForecast {
  const PollenForecastModel({
    required super.regionCode,
    required super.date,
    required super.pollenTypes,
    required super.plants,
  });

  factory PollenForecastModel.fromJson(Map<String, dynamic> json) {
    final regionCode = json['regionCode'] as String? ?? 'EG';
    final dailyInfo = json['dailyInfo'] as List<dynamic>? ?? [];

    if (dailyInfo.isEmpty) {
      return PollenForecastModel.fallback();
    }

    final firstDay = dailyInfo.first as Map<String, dynamic>;
    final dateMap = firstDay['date'] as Map<String, dynamic>? ?? {};
    final date = DateTime(
      dateMap['year'] as int? ?? DateTime.now().year,
      dateMap['month'] as int? ?? DateTime.now().month,
      dateMap['day'] as int? ?? DateTime.now().day,
    );

    final pollenTypesJson = firstDay['pollenTypeInfo'] as List<dynamic>? ?? [];
    final pollenTypes = pollenTypesJson
        .map((e) => PollenTypeInfoModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final plantInfoJson = firstDay['plantInfo'] as List<dynamic>? ?? [];
    final plants = plantInfoJson
        .map((e) => PlantInfoModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return PollenForecastModel(
      regionCode: regionCode,
      date: date,
      pollenTypes: pollenTypes,
      plants: plants,
    );
  }

  factory PollenForecastModel.fallback() {
    return PollenForecastModel(
      regionCode: 'EG',
      date: DateTime.now(),
      pollenTypes: const [
        PollenTypeInfoModel(
          code: 'GRASS',
          displayName: 'Grass Pollen',
          inSeason: true,
          indexValue: 2,
          category: 'LOW',
          healthRecommendations: [
            'Conditions are generally favorable for outdoor activities.',
            'Keep windows closed during high wind hours.'
          ],
        ),
        PollenTypeInfoModel(
          code: 'TREE',
          displayName: 'Tree Pollen',
          inSeason: true,
          indexValue: 3,
          category: 'MODERATE',
          healthRecommendations: [
            'Tree pollen count is moderate today.',
            'Consider wearing sunglasses outdoors.'
          ],
        ),
        PollenTypeInfoModel(
          code: 'WEED',
          displayName: 'Weed Pollen',
          inSeason: false,
          indexValue: 1,
          category: 'VERY_LOW',
          healthRecommendations: [],
        ),
      ],
      plants: const [
        PlantInfoModel(
          code: 'OLIVE',
          displayName: 'Olive Tree',
          inSeason: true,
          indexValue: 2,
          category: 'LOW',
        ),
        PlantInfoModel(
          code: 'BIRCH',
          displayName: 'Birch',
          inSeason: true,
          indexValue: 3,
          category: 'MODERATE',
        ),
      ],
    );
  }
}
