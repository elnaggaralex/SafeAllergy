import 'package:flutter/material.dart';
import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/main.dart';

class AllergySelectionScreen extends StatefulWidget {
  final bool isEditing;
  const AllergySelectionScreen({super.key, this.isEditing = false});

  @override
  State<AllergySelectionScreen> createState() => _AllergySelectionScreenState();
}

class _AllergySelectionScreenState extends State<AllergySelectionScreen> {
  final Color _primaryColor = const Color(0xFF13EC5B);
  final List<String> _selectedAllergies = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedAllergies.addAll(PreferencesService.selectedAllergies);
  }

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
    final bgColor = isDark ? const Color(0xFF102216) : const Color(0xFFF9FAF9);
    final textColor = isDark ? Colors.white : const Color(0xFF111813);
    final subTextColor = isDark ? Colors.grey[400] : const Color(0xFF4B5563);

    final filteredAllergies = PreferencesService.allergyData
        .where(
          (allergy) {
            final label = _getAllergyLabel(context, allergy);
            return label.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                   allergy['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
          },
        )
        .toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isEditing ? l10n.editAllergies : l10n.onboarding,
          style: TextStyle(
            color: textColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Page Indicator
            if (!widget.isEditing)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDot(false, isDark),
                    _buildDot(false, isDark),
                    _buildDot(false, isDark),
                    _buildDot(true, isDark), // Active dash
                  ],
                ),
              ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.whatAreYouAllergicTo,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.selectAppliedDesc,
                      style: TextStyle(
                        color: subTextColor,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? Colors.grey[800] : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          hintText: l10n.searchAllergies,
                          hintStyle: TextStyle(
                            color: isDark ? Colors.grey[500] : Colors.grey[400],
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: isDark
                                ? Colors.grey[400]
                                : const Color(0xFF6B7280),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1.1,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                      itemCount: filteredAllergies.length,
                      itemBuilder: (context, index) {
                        final allergy = filteredAllergies[index];
                        final isSelected = _selectedAllergies.contains(
                          allergy['name'],
                        );

                        return GestureDetector(
                          onTap: () => _toggleAllergy(allergy['name']),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[900] : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? _primaryColor
                                    : (isDark
                                          ? Colors.grey[800]!
                                          : Colors.transparent),
                                width: 2,
                              ),
                              boxShadow: [
                                if (!isDark)
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? _primaryColor.withOpacity(0.2)
                                        : (isDark
                                              ? Colors.grey[800]
                                              : const Color(0xFFF3F4F6)),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    allergy['icon'],
                                    color: isSelected
                                        ? const Color(0xFF0C9B3B) // Darker green for icon
                                        : (isDark
                                              ? Colors.grey[400]
                                              : const Color(0xFF6B7280)),
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _getAllergyLabel(context, allergy),
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Bottom Sticky Bar
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: bgColor,
                boxShadow: [
                  BoxShadow(
                    color: bgColor,
                    blurRadius: 20,
                    spreadRadius: 20,
                    offset: const Offset(0, -20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        PreferencesService.selectedAllergies =
                            _selectedAllergies;
                        PreferencesService.hasCompletedSetup = true;

                        if (widget.isEditing) {
                          Navigator.pop(context, true);
                        } else {
                          // Navigate to Home
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                            (route) => false,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        foregroundColor: const Color(0xFF102216),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.isEditing ? l10n.save : l10n.getStarted,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (!widget.isEditing) const SizedBox(width: 8),
                          if (!widget.isEditing)
                            const Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.updateAllergyProfileLater,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: subTextColor,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getAllergyLabel(BuildContext context, Map<String, dynamic> allergy) {
    final l10n = AppLocalizations.of(context)!;
    final key = allergy['labelKey'] as String;
    switch (key) {
      case 'dairy':
        return l10n.dairy;
      case 'peanuts':
        return l10n.peanuts;
      case 'eggs':
        return l10n.eggs;
      case 'shellfish':
        return l10n.shellfish;
      case 'soy':
        return l10n.soy;
      case 'treeNuts':
        return l10n.treeNuts;
      case 'gluten':
        return l10n.gluten;
      case 'other':
        return l10n.other;
      default:
        return allergy['name'] as String;
    }
  }

  Widget _buildDot(bool isActive, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: isActive ? 24 : 6,
      decoration: BoxDecoration(
        color: isActive
            ? _primaryColor
            : (isDark ? Colors.grey[700] : const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
