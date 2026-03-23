import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'firebase_options.dart';
import 'screens/onboarding_screen.dart';
import 'screens/scanner_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/allergy_selection_screen.dart';

import 'package:safe_allergy/services/preferences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PreferencesService.init();
  OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'SafeAllergy');
  runApp(const SafeFoodApp());
}

class SafeFoodApp extends StatelessWidget {
  const SafeFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeFood',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ar'), // Force Arabic for demonstration
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF6F8F6),
        primaryColor: const Color(0xFF13EC5B),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (!PreferencesService.hasSeenOnboarding) {
            return const OnboardingScreen();
          }
          if (!PreferencesService.hasCompletedSetup) {
            return const AllergySelectionScreen();
          }
          return const HomeScreen();
        },
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  bool get _isLoggedIn => FirebaseAuth.instance.currentUser != null;

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;
    switch (_currentIndex) {
      case 0:
        activeScreen = _buildHomeContent(context);
        break;
      case 1:
        activeScreen = DiscoverScreen(
          onBack: () => setState(() => _currentIndex = 0),
        );
        break;
      case 2:
        activeScreen = SavedScreen(
          onExplore: () => setState(() => _currentIndex = 1),
        );
        break;
      case 3:
        activeScreen = _isLoggedIn
            ? const ProfileScreen()
            : const SignupScreen();
        break;
      default:
        activeScreen = _buildHomeContent(context);
    }

    return Scaffold(
      body: activeScreen,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ScannerScreen()),
          );
        },
        backgroundColor: const Color(0xFF13EC5B),
        shape: const CircleBorder(),
        elevation: 8,
        child: const Icon(Icons.qr_code_scanner, color: Colors.black, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            _buildScanNowCard(context),
            _buildAllergyProfile(context),
            _buildRecommended(context),
            _buildLatestTips(context),
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    // Use displayName, falling back to the part before '@' in the email.
    final displayName = (user?.displayName?.isNotEmpty == true)
        ? user!.displayName!
        : (user?.email?.split('@').first ?? 'User');
    final photoUrl = user?.photoURL;

    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = 3;
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF13EC5B), width: 2),
              ),
              child: ClipOval(
                child: photoUrl != null
                    ? Image.network(photoUrl, fit: BoxFit.cover)
                    : Container(
                        color: const Color(0xFFD4E7D6),
                        alignment: Alignment.center,
                        child: Text(
                          displayName[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF13EC5B),
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.helloName(displayName),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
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

  Widget _buildScanNowCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: const Color(0xFF13EC5B),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF13EC5B).withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.scanNow,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 200,
                  child: Text(
                    l10n.scanNowDesc,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ScannerScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  icon: const Icon(Icons.qr_code_scanner, size: 20),
                  label: Text(
                    l10n.openScanner,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Positioned(
              right: -30,
              bottom: -40,
              child: Icon(
                Icons.qr_code_scanner,
                size: 140,
                color: Colors.black.withValues(alpha: 0.05),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllergyProfile(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.allergyProfile,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Colors.black54,
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            const AllergySelectionScreen(isEditing: true),
                      ),
                    );
                    setState(() {}); // Refresh after editing
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF10C44B),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    l10n.edit,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                ...PreferencesService.selectedAllergies.map((allergy) {
                  final emoji = PreferencesService.getEmojiForAllergy(allergy);
                  final labelKey = PreferencesService.getLabelKeyForAllergy(
                    allergy,
                  );
                  final l10n = AppLocalizations.of(context)!;
                  String localizedName = allergy;
                  switch (labelKey) {
                    case 'dairy':
                      localizedName = l10n.dairy;
                      break;
                    case 'peanuts':
                      localizedName = l10n.peanuts;
                      break;
                    case 'eggs':
                      localizedName = l10n.eggs;
                      break;
                    case 'shellfish':
                      localizedName = l10n.shellfish;
                      break;
                    case 'soy':
                      localizedName = l10n.soy;
                      break;
                    case 'treeNuts':
                      localizedName = l10n.treeNuts;
                      break;
                    case 'gluten':
                      localizedName = l10n.gluten;
                      break;
                    case 'other':
                      localizedName = l10n.other;
                      break;
                  }
                  return _buildAllergyChip(emoji, localizedName);
                }),
                const SizedBox(width: 8),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade400,
                      style: BorderStyle.none,
                    ),
                  ),
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              const AllergySelectionScreen(isEditing: true),
                        ),
                      );
                      setState(() {}); // Refresh after editing
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      side: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1.5,
                        strokeAlign: BorderSide.strokeAlignInside,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon: const Icon(Icons.add, size: 18, color: Colors.grey),
                    label: Text(
                      l10n.add,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllergyChip(String emoji, String text) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          const Icon(Icons.check_circle, color: Color(0xFF10C44B), size: 18),
        ],
      ),
    );
  }

  Widget _buildRecommended(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.recommendedForYou,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF10C44B),
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l10n.seeAll,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildRestaurantCard(
            'The Green Bistro',
            'Peanut-Free Kitchen • 0.8 mi',
            '4.8',
            '(120+ reviews)',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAMeZBHAFZRmT0BoM8bZRU8ohzw5GgVdaCnQgpKbUbQeoQvZwCyfsfpu2ZkTJITFgigpjibAd8zRGM0V3doTobDX-U3v_bOZSnF319tucPuwTWwIWXEp8KOTs7kbdvsqCKU7-dtmcIhZrw0YtLhXtm8z5IHs-Nm__aHFzxqmTMTEZQFJGHDMiozW69WVEQ08Zr7B7k6x5suwpyMFvMclxEEbkMTEkUzUo57-l68Fko6PkbcUUW-yMbZSf-GjRt7MnNsploJnxtbJrs',
          ),
          const SizedBox(height: 12),
          _buildRestaurantCard(
            'Pure Eats Cafe',
            'Dairy-Free Specialist • 1.2 mi',
            '4.6',
            '(85 reviews)',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCWCZdLyRCWe8muN1u-rINodqT1pJ2m1CavYf0qT0BLWLXQH8PrkV6NfIxx1Bdkk15mJSs3Cn51BxL7tdZsOHn-qhTDA77qFAfculKiHfw41F3ETcXE1gi_SpGblMYXvTZRXhJ78l9d-Q-h0B2ur6rGhd1vWFZRX7Fc8-MyUdbBqYXT72xTghmIMOKJzGXgftefDyI_iL1KBhZrHe5PP8ReDsnhC4ciq5NTzwYU3rxlC5KdnzLIccA-bXmtwqEp-jAm2cR4vp6FS2k',
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(
    String title,
    String subtitle,
    String rating,
    String reviews,
    String imageUrl,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageUrl,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF13EC5B).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.verified_user,
                            size: 12,
                            color: Colors.black87,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'SAFE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      reviews,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLatestTips(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.latestTips,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBYUFsB3Yk1GvSJHyfjXjCudPJYN2PPvQ1ACMA8XP0TwvJw0OtBIFoB-c8k9pCxoEA9fn7bxhW4dOS7VOykQ_SYQdZkIRZFG8jxUubJSMINCQGH2IMt4ULInGrPuLA0TTjBQSxb4UdDyM2dKwO8DODqENtMzkoDDKF_pYbwMPBpmXrLjGbcxbE4SwTUJNvBIvuXo1teejzyAP9SRD7KEpjlNh3eCNlgcPW5z20dA30cKNGTWiIElJ6F-81crzLbSh_4w9MVyiAdY1Q',
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'EDUCATION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          color: Color(0xFF10C44B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Avoiding Cross-Contamination at Home',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Learn the best practices for organizing your kitchen to prevent accidental exposure...',
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Text(
                            'Read Article',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      elevation: 10,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildNavItem(
              Icons.home,
              l10n.home,
              _currentIndex == 0,
              onTap: () {
                setState(() => _currentIndex = 0);
              },
            ),
            _buildNavItem(
              Icons.explore,
              l10n.discover,
              _currentIndex == 1,
              onTap: () {
                setState(() => _currentIndex = 1);
              },
            ),
            const SizedBox(width: 40), // Spacing for floating action button
            _buildNavItem(
              Icons.bookmark,
              l10n.saved,
              _currentIndex == 2,
              onTap: () {
                setState(() => _currentIndex = 2);
              },
            ),
            _buildNavItem(
              Icons.person,
              l10n.profile,
              _currentIndex == 3,
              onTap: () {
                setState(() => _currentIndex = 3);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected, {
    VoidCallback? onTap,
  }) {
    final color = isSelected ? const Color(0xFF10C44B) : Colors.grey[400];
    return InkWell(
      onTap: onTap ?? () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
