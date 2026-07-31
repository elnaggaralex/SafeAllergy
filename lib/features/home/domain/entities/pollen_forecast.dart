import 'package:equatable/equatable.dart';

class PollenTypeInfo extends Equatable {
  final String code; // 'GRASS', 'TREE', 'WEED'
  final String displayName;
  final bool inSeason;
  final int indexValue; // 0 to 5
  final String category; // 'VERY_LOW', 'LOW', 'MODERATE', 'HIGH', 'VERY_HIGH'
  final List<String> healthRecommendations;

  const PollenTypeInfo({
    required this.code,
    required this.displayName,
    required this.inSeason,
    required this.indexValue,
    required this.category,
    required this.healthRecommendations,
  });

  @override
  List<Object?> get props => [code, displayName, inSeason, indexValue, category, healthRecommendations];
}

class PlantInfo extends Equatable {
  final String code;
  final String displayName;
  final bool inSeason;
  final int indexValue;
  final String category;

  const PlantInfo({
    required this.code,
    required this.displayName,
    required this.inSeason,
    required this.indexValue,
    required this.category,
  });

  @override
  List<Object?> get props => [code, displayName, inSeason, indexValue, category];
}

class PollenForecast extends Equatable {
  final String regionCode;
  final DateTime date;
  final List<PollenTypeInfo> pollenTypes;
  final List<PlantInfo> plants;

  const PollenForecast({
    required this.regionCode,
    required this.date,
    required this.pollenTypes,
    required this.plants,
  });

  String get overallCategory {
    if (pollenTypes.isEmpty) return 'LOW';
    int maxVal = 0;
    String maxCat = 'LOW';
    for (final type in pollenTypes) {
      if (type.indexValue > maxVal) {
        maxVal = type.indexValue;
        maxCat = type.category;
      }
    }
    return maxCat;
  }

  int get overallIndex {
    if (pollenTypes.isEmpty) return 1;
    int maxVal = 0;
    for (final type in pollenTypes) {
      if (type.indexValue > maxVal) {
        maxVal = type.indexValue;
      }
    }
    return maxVal;
  }

  @override
  List<Object?> get props => [regionCode, date, pollenTypes, plants];
}
