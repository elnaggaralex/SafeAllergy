import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/scanner/presentation/pages/scanner_page.dart';
import 'package:safe_allergy/features/discover/presentation/pages/discover_page.dart';
import 'package:safe_allergy/features/saved/presentation/pages/saved_page.dart';
import 'package:safe_allergy/features/profile/presentation/pages/profile_page.dart';
import 'package:safe_allergy/features/auth/presentation/pages/auth_page.dart';
import '../widgets/home_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 390),
        child: Scaffold(
          body: activeScreen,
          bottomNavigationBar: _buildBottomNavigationBar(context),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.only(top: 10, left: 8, right: 8, bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                border: const Border(
                  top: BorderSide(
                    color: Color(0x1F22C55E), // rgba(34,197,94,0.12)
                    width: 1,
                  ),
                ),
              ),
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
                  const SizedBox(width: 70), // Spacing for floating center FAB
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
            ),
          ),
        ),
        Positioned(
          top: -24,
          left: 0,
          right: 0,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const ScannerPage()),
                    );
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                      ),
                      border: Border.all(color: Colors.white, width: 3.5),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF22C55E).withValues(alpha: 0.55),
                          blurRadius: 24,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.scanNow,
                  style: const TextStyle(
                    color: Color(0xFF16A34A),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: isSelected
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFDCFCE7), Color(0xFFBBF7D0)],
                    )
                  : null,
            ),
            child: Icon(
              icon,
              color: isSelected ? const Color(0xFF16A34A) : const Color(0xFF9CA3AF),
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFF16A34A) : const Color(0xFF9CA3AF),
              fontSize: 10.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
