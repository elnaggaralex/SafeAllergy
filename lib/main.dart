import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'firebase_options.dart';

import 'package:safe_allergy/services/preferences_service.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/allergy_selection/allergy_selection_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/signup/signup_screen.dart';
import 'package:safe_allergy/core/injection/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  await PreferencesService.init();
  OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'SafeAllergy');
  runApp(const SafeFoodApp());
}

class SafeFoodApp extends StatelessWidget {
  const SafeFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeAllergy',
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

          if (snapshot.data == null) {
            return const SignupScreen();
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
