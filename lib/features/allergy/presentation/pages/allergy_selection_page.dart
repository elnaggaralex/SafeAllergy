import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/core/config/feature_flags.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/home/presentation/pages/home_page.dart';
import 'package:safe_allergy/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:safe_allergy/core/injection/injection_container.dart';
import '../blocs/allergy_bloc.dart';
import '../blocs/allergy_state.dart';

class AllergySelectionPage extends StatelessWidget {
  final bool isEditing;
  const AllergySelectionPage({super.key, this.isEditing = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AllergyBloc>()..add(LoadSelectedAllergiesEvent()),
      child: AllergySelectionView(isEditing: isEditing),
    );
  }
}

class AllergySelectionView extends StatefulWidget {
  final bool isEditing;
  const AllergySelectionView({super.key, this.isEditing = false});

  @override
  State<AllergySelectionView> createState() => _AllergySelectionViewState();
}

class _AllergySelectionViewState extends State<AllergySelectionView> {
  final List<String> _selectedAllergies = [];

  void _toggleAllergy(String name) {
    setState(() {
      if (_selectedAllergies.contains(name)) {
        _selectedAllergies.remove(name);
      } else {
        _selectedAllergies.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF102216) : const Color(0xFFF7FDF9);
    final textColor = isDark ? Colors.white : const Color(0xFF111813);
    final subTextColor = isDark ? Colors.grey[400]! : const Color(0xFF4B5563);

    final gradientColors = isDark
        ? [const Color(0xFF0F1E14), const Color(0xFF0C1710)]
        : [const Color(0xFFF7FDF9), const Color(0xFFEAFBF0)];

    final filteredAllergies = PreferencesService.allergyData;
    final foodAllergies = filteredAllergies.where((a) => a['category'] == 'food').toList();
    final envAllergies = filteredAllergies.where((a) => a['category'] == 'environmental').toList();

    return BlocListener<AllergyBloc, AllergyState>(
      listener: (context, state) {
        if (state is AllergyLoaded) {
          setState(() {
            _selectedAllergies.clear();
            _selectedAllergies.addAll(state.selectedAllergies);
          });
        }
        if (state is AllergyUpdated) {
          if (widget.isEditing) {
            Navigator.pop(context, true);
          } else {
            PreferencesService.hasCompletedSetup = true;
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const HomePage()),
              (route) => false,
            );
          }
        }
      },
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
            onPressed: () {
              if (widget.isEditing) {
                Navigator.pop(context);
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const OnboardingPage()),
                );
              }
            },
          ),
          title: Text(
            l10n.determineAllergyTypes,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: false,
          titleSpacing: 0,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Text(
                          l10n.determineAllergyTypesDesc,
                          style: TextStyle(
                            color: subTextColor,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildSectionHeader(
                          title: l10n.foodAllergy,
                          icon: Icons.restaurant,
                          textColor: textColor,
                        ),
                        const SizedBox(height: 12),
                        _buildGrid(foodAllergies, isDark, textColor),
                        if (FeatureFlags.enableEnvironmentalAllergies &&
                            envAllergies.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          _buildSectionHeader(
                            title: l10n.environmentalAllergy,
                            icon: Icons.eco,
                            textColor: textColor,
                          ),
                          const SizedBox(height: 12),
                          _buildGrid(envAllergies, isDark, textColor),
                        ],
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
                _buildBottomBar(l10n, isDark, bgColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required IconData icon,
    required Color textColor,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF15803D),
          size: 22,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(List<Map<String, dynamic>> allergies, bool isDark, Color textColor) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.85,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: allergies.length,
      itemBuilder: (context, index) {
        final allergy = allergies[index];
        final name = allergy['name'] as String;
        final isSelected = _selectedAllergies.contains(name);
        final label = _getAllergyLabel(context, allergy);
        final emoji = allergy['emoji'] as String;
        final softBgColor = Color(allergy['bgColor'] as int);

        return Stack(
          clipBehavior: Clip.none,
          children: [
            GestureDetector(
              onTap: () => _toggleAllergy(name),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1B2B20) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected 
                        ? const Color(0xFF16A34A) 
                        : (isDark ? Colors.grey[800]! : const Color(0xFFE5E7EB)),
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isDark ? softBgColor.withValues(alpha: 0.15) : softBgColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        emoji,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                top: -5,
                left: -5,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Color(0xFF16A34A),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildBottomBar(AppLocalizations l10n, bool isDark, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F1E14) : const Color(0xFFEAFBF0),
        boxShadow: [
          BoxShadow(
            color: isDark ? const Color(0xFF0F1E14) : const Color(0xFFEAFBF0),
            blurRadius: 16,
            spreadRadius: 16,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              context.read<AllergyBloc>().add(UpdateSelectedAllergiesEvent(_selectedAllergies));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF046A38),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.saveChanges,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.assignment_turned_in, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getAllergyLabel(BuildContext context, Map<String, dynamic> allergy) {
    final l10n = AppLocalizations.of(context)!;
    final key = allergy['labelKey'] as String;
    switch (key) {
      case 'dairy': return l10n.dairy;
      case 'peanuts': return l10n.peanuts;
      case 'eggs': return l10n.eggs;
      case 'shellfish': return l10n.shellfish;
      case 'soy': return l10n.soy;
      case 'treeNuts': return l10n.treeNuts;
      case 'gluten': return l10n.gluten;
      case 'wheat': return l10n.wheat;
      case 'celiacGluten': return l10n.celiacGluten;
      case 'milkAllergy': return l10n.milkAllergy;
      case 'eggAllergy': return l10n.eggAllergy;
      case 'fish': return l10n.fish;
      case 'sesame': return l10n.sesame;
      case 'mustard': return l10n.mustard;
      case 'celery': return l10n.celery;
      case 'lupin': return l10n.lupin;
      case 'sulfites': return l10n.sulfites;
      case 'dustMites': return l10n.dustMites;
      case 'pollen': return l10n.pollen;
      case 'animalDander': return l10n.animalDander;
      case 'mold': return l10n.mold;
      case 'other': return l10n.other;
      default: return allergy['name'] as String;
    }
  }
}
