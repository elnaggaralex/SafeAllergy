import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/scanner/presentation/pages/scanner_page.dart';
import 'package:safe_allergy/features/discover/presentation/pages/discover_page.dart';
import 'package:safe_allergy/features/saved/presentation/pages/saved_page.dart';
import 'package:safe_allergy/features/profile/presentation/pages/profile_page.dart';
import 'package:safe_allergy/features/auth/presentation/pages/auth_page.dart';
import 'home_content.dart';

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
        activeScreen = HomeContent(
          onProfileTap: () => setState(() => _currentIndex = 3),
          onExploreTap: () => setState(() => _currentIndex = 1),
        );
        break;
      case 1:
        activeScreen = DiscoverPage(
          onBack: () => setState(() => _currentIndex = 0),
        );
        break;
      case 2:
        activeScreen = SavedPage(
          onExplore: () => setState(() => _currentIndex = 1),
        );
        break;
      case 3:
        activeScreen = _isLoggedIn
            ? const ProfilePage()
            : const AuthPage();
        break;
      default:
        activeScreen = HomeContent(
          onProfileTap: () => setState(() => _currentIndex = 3),
          onExploreTap: () => setState(() => _currentIndex = 1),
        );
    }

    return Scaffold(
      body: activeScreen,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ScannerPage()),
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

  Widget _buildBottomNavigationBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      elevation: 10,
      padding: EdgeInsets.zero, // Remove default padding to control layout better
      height: 70, // Increased height for better clearance
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Expanded(
            child: _buildNavItem(
              Icons.home,
              l10n.home,
              _currentIndex == 0,
              onTap: () => setState(() => _currentIndex = 0),
            ),
          ),
          Expanded(
            child: _buildNavItem(
              Icons.explore,
              l10n.discover,
              _currentIndex == 1,
              onTap: () => setState(() => _currentIndex = 1),
            ),
          ),
          const SizedBox(width: 80), // Balanced spacing for floating action button
          Expanded(
            child: _buildNavItem(
              Icons.bookmark,
              l10n.saved,
              _currentIndex == 2,
              onTap: () => setState(() => _currentIndex = 2),
            ),
          ),
          Expanded(
            child: _buildNavItem(
              Icons.person,
              l10n.profile,
              _currentIndex == 3,
              onTap: () => setState(() => _currentIndex = 3),
            ),
          ),
        ],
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
