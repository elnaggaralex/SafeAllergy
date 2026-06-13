import 'package:dartz/dartz.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import '../../../../core/data/datasources/preferences_local_data_source.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/allergy_repository.dart';

class AllergyRepositoryImpl implements AllergyRepository {
  final PreferencesLocalDataSource localDataSource;

  AllergyRepositoryImpl({required this.localDataSource});

  static final Map<String, List<String>> _allergyMap = {
    'Dairy': ['en:milk', 'en:dairy', 'fr:lait', 'en:butter', 'en:cheese', 'en:cream', 'en:yogurt'],
    'Peanuts': ['en:peanuts', 'fr:arachides', 'en:peanut'],
    'Gluten': ['en:gluten', 'fr:gluten', 'en:wheat', 'en:barley', 'en:rye', 'en:oats'],
    'Shellfish': ['en:crustaceans', 'en:molluscs', 'fr:crustaces', 'fr:mollusques', 'en:shrimp', 'en:prawns', 'en:crab', 'en:lobster'],
    'Eggs': ['en:eggs', 'fr:oeufs', 'en:egg'],
    'Soy': ['en:soya', 'fr:soja', 'en:soy', 'en:soybeans', 'en:soybean'],
    'Tree Nuts': ['en:nuts', 'fr:fruits-a-coque', 'en:hazelnuts', 'en:hazelnut', 'en:almonds', 'en:almond', 'en:walnuts', 'en:walnut', 'en:cashews', 'en:cashew', 'en:pistachios', 'en:pistachio'],
    'Wheat': ['en:wheat', 'fr:ble'],
    'Fish': ['en:fish', 'fr:poisson', 'en:salmon', 'en:tuna', 'en:cod'],
    'Sesame': ['en:sesame-seeds', 'en:sesame', 'fr:sesame'],
    'Mustard': ['en:mustard', 'fr:moutarde'],
    'Celery': ['en:celery', 'fr:celeri'],
    'Lupin': ['en:lupin', 'fr:lupin'],
    'Sulfites': ['en:sulphur-dioxide-and-sulphites', 'en:sulphites', 'en:sulfites', 'fr:anhydride-sulfureux-et-sulfites'],
  };

  @override
  List<String> getSelectedAllergies() {
    return localDataSource.getSelectedAllergies();
  }

  @override
  Future<Either<Failure, void>> setSelectedAllergies(List<String> allergies) async {
    try {
      await localDataSource.setSelectedAllergies(allergies);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  List<String> getProductAllergens(Product product) {
    final List<String> tags = [];
    final dynamic p = product;
    
    if (p.allergens != null) {
      if (p.allergens is List) {
        tags.addAll(List<String>.from(p.allergens));
      } else {
        final ids = p.allergens.ids;
        if (ids != null && ids is List) {
          tags.addAll(List<String>.from(ids));
        }
      }
    }
    
    try {
      if (p.allergensTags != null && p.allergensTags is List) {
        tags.addAll(List<String>.from(p.allergensTags));
      }
    } catch (_) {}

    if (tags.isEmpty) return [];
    
    final List<String> foundAllergens = [];
    for (var entry in _allergyMap.entries) {
      if (tags.any((tag) => entry.value.contains(tag.toLowerCase()))) {
        foundAllergens.add(entry.key);
      }
    }
    return foundAllergens.toSet().toList();
  }

  @override
  bool isProductSafe(Product product) {
    final productAllergens = getProductAllergens(product);
    final selectedAllergies = getSelectedAllergies();
    return !productAllergens.any((a) => selectedAllergies.contains(a));
  }

  @override
  List<String> getFreeFromAllergens(Product product) {
    final productAllergens = getProductAllergens(product);
    return _allergyMap.keys.where((a) => !productAllergens.contains(a)).toList();
  }
}
