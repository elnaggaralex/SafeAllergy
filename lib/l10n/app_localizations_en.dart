// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SafeFood';

  @override
  String helloName(String name) {
    return 'Hello, $name!';
  }

  @override
  String profileSafePercentage(String percentage) {
    return 'Your profile is $percentage% safe';
  }

  @override
  String get scanNow => 'Scan Now';

  @override
  String get scanNowDesc =>
      'Instantly check if a product is safe for your allergies.';

  @override
  String get openScanner => 'Open Scanner';

  @override
  String get allergyProfile => 'YOUR ALLERGY PROFILE';

  @override
  String get edit => 'Edit';

  @override
  String get peanuts => 'Peanuts';

  @override
  String get dairy => 'Dairy';

  @override
  String get eggs => 'Eggs';

  @override
  String get add => 'Add';

  @override
  String get recommendedForYou => 'Recommended for You';

  @override
  String get seeAll => 'See All';

  @override
  String get latestTips => 'Latest Tips';

  @override
  String get home => 'Home';

  @override
  String get discover => 'Discover';

  @override
  String get saved => 'Saved';

  @override
  String get profile => 'Profile';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get eatWithConfidence => 'Eat with Confidence';

  @override
  String get eatWithConfidenceDesc =>
      'Navigate menus, scan labels, and discover safe dining options tailored specifically to your unique allergy profile.';

  @override
  String get scanAndVerify => 'Scan & Verify';

  @override
  String get scanAndVerifyDesc =>
      'Instantly check any product barcode to see if it\'s safe for your specific allergy profile.';

  @override
  String get findSafePlaces => 'Find Safe Places';

  @override
  String get findSafePlacesDesc =>
      'Discover restaurants and stores nearby that cater specifically to your allergy needs with verified menus.';

  @override
  String get scanProduct => 'Scan Product';

  @override
  String get positionBarcode => 'Position barcode within the frame';

  @override
  String get goodLighting => 'Good lighting';

  @override
  String get stayCentered => 'Stay centered';

  @override
  String get safeForYou => 'SAFE FOR YOU';

  @override
  String get peanutFree => 'PEANUT-FREE';

  @override
  String get organicAlmondMilk => 'Organic Almond Milk';

  @override
  String get pureNatureFoods => 'PureNature Foods • 1L';

  @override
  String get calories => 'Calories';

  @override
  String get sugar => 'Sugar';

  @override
  String get fats => 'Fats';

  @override
  String get viewFullIngredientList => 'View Full Ingredient List';

  @override
  String get history => 'History';

  @override
  String get cameraPermission => 'Camera Permission';

  @override
  String get cameraPermissionRequired =>
      'Camera permission is required to scan product barcodes for allergens. Please enable it in your device settings.';

  @override
  String get settings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get safePlacesFinder => 'Safe Places Finder';

  @override
  String get searchSafeRestaurants => 'Search for safe restaurants or stores';

  @override
  String get nutFree => 'Nut-Free';

  @override
  String get glutenFree => 'Gluten-Free';

  @override
  String get dairyFree => 'Dairy-Free';

  @override
  String get nearbySafeChoices => 'Nearby Safe Choices';

  @override
  String get safeFoodVerified => 'SAFE FOOD VERIFIED';

  @override
  String get viewDetails => 'View Details';

  @override
  String get viewMap => 'View Map';
}
