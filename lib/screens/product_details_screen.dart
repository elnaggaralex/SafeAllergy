import 'package:flutter/material.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/services/allergy_service.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/widgets/allergy_item_chip.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF13EC5B);
    final productAllergens = AllergyService.getProductAllergens(product);

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0A0A0A)
          : const Color(0xFFF6F8F6),
      body: CustomScrollView(
        slivers: [
          // Elegant App Bar with Product Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: isDark ? const Color(0xFF102216) : primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: product.imageFrontUrl != null
                  ? Image.network(product.imageFrontUrl!, fit: BoxFit.cover)
                  : Container(
                      color: primaryColor.withValues(alpha: 0.2),
                      child: Icon(
                        Icons.fastfood,
                        size: 100,
                        color: primaryColor,
                      ),
                    ),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black.withValues(alpha: 0.3),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.brands ?? 'Unknown Brand',
                              style: TextStyle(
                                fontSize: 16,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.productName ?? 'Unknown Product',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildSafetyBadge(l10n, primaryColor),
                    ],
                  ),

                  // Allergens Section
                  if (productAllergens.isNotEmpty) ...[
                    _buildSectionTitle('Allergens Found', isDark),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: productAllergens.map((allergy) {
                        final isUserAllergy = PreferencesService.selectedAllergies.contains(allergy);
                        return AllergyItemChip(
                          allergyName: allergy,
                          isWarning: isUserAllergy,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],

                  // Nutrition Summary
                  _buildSectionTitle('Nutrition Facts', isDark),
                  const SizedBox(height: 16),
                  _buildNutritionGrid(product, isDark),

                  const SizedBox(height: 32),

                  // Ingredients
                  _buildSectionTitle('Ingredients', isDark),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
                      ),
                    ),
                    child: Text(
                      product.ingredientsText ??
                          'No ingredients data available.',
                      style: TextStyle(
                        fontSize: 15,
                        color: isDark ? Colors.grey[300] : Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Additional Info (Categories, Labels)
                  if (product.categories != null &&
                      product.categories!.isNotEmpty) ...[
                    _buildSectionTitle('Categories', isDark),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: product.categories!
                          .split(',')
                          .take(5)
                          .map((cat) => _buildChip(cat.trim(), isDark))
                          .toList(),
                    ),
                  ],

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
  }

  Widget _buildSafetyBadge(AppLocalizations l10n, Color primaryColor) {
    final isSafe = AllergyService.isProductSafe(product);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSafe ? primaryColor.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSafe ? primaryColor.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSafe ? Icons.check_circle : Icons.warning_rounded,
            color: isSafe ? primaryColor : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            (isSafe ? l10n.safeForYou : l10n.notSafeForYou).toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSafe ? primaryColor : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionGrid(Product product, bool isDark) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 2.5,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        _buildNutritionItem(
          'Energy',
          '${product.nutriments?.getValue(Nutrient.energyKCal, PerSize.oneHundredGrams)?.toInt() ?? 0} kcal',
          isDark,
        ),
        _buildNutritionItem(
          'Proteins',
          '${product.nutriments?.getValue(Nutrient.proteins, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 0}g',
          isDark,
        ),
        _buildNutritionItem(
          'Carbs',
          '${product.nutriments?.getValue(Nutrient.carbohydrates, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 0}g',
          isDark,
        ),
        _buildNutritionItem(
          'Fat',
          '${product.nutriments?.getValue(Nutrient.fat, PerSize.oneHundredGrams)?.toStringAsFixed(1) ?? 0}g',
          isDark,
        ),
      ],
    );
  }

  Widget _buildNutritionItem(String label, String value, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: isDark ? Colors.grey[300] : Colors.black87,
        ),
      ),
    );
  }
}
