import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'firebase_options.dart';

import 'package:safe_allergy/services/preferences_service.dart';
import 'package:safe_allergy/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:safe_allergy/features/allergy/presentation/pages/allergy_selection_page.dart';
import 'package:safe_allergy/features/home/presentation/pages/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';
import 'package:safe_allergy/core/injection/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  await PreferencesService.init();
  OpenFoodAPIConfiguration.userAgent = UserAgent(
    name: 'SafeAllergy',
    version: '1.0.0',
    system: 'iOS/Android',
    comment: 'Allergy checking app for the Egyptian market',
  );
  runApp(const SafeFoodApp());
}

class SafeFoodApp extends StatelessWidget {
  const SafeFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LocationCubit>(
      create: (context) => di.sl<LocationCubit>()..fetchUserLocation(locale: 'ar'),
      child: MaterialApp(
      title: 'حساسية آمنة',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ar'), // Force Arabic for demonstration
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF0FDF4),
        primaryColor: const Color(0xFF16A34A),
        textTheme: GoogleFonts.cairoTextTheme(ThemeData.light().textTheme),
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
            return const OnboardingPage();
          }

          // If logged in but hasn't completed setup, show allergy selection
          if (snapshot.data != null && !PreferencesService.hasCompletedSetup) {
            return const AllergySelectionPage();
          }

          // Otherwise, always show HomePage (it handles its own guest mode)
          return const HomePage();
        },
      ),
    ),
  );
}
}
