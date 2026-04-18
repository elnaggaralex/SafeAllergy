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
  String get shellfish => 'Shellfish';

  @override
  String get soy => 'Soy';

  @override
  String get treeNuts => 'Tree Nuts';

  @override
  String get gluten => 'Gluten';

  @override
  String get other => 'Other';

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
      'Discover stores and stores nearby that cater specifically to your allergy needs with verified menus.';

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
  String get searchSafeRestaurants => 'Search for safe stores or stores';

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

  @override
  String get createAccount => 'Create your account';

  @override
  String get joinCommunity =>
      'Join our community to ensure your food is always safe.';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'John Doe';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get password => 'Password';

  @override
  String get signUp => 'Sign Up';

  @override
  String get orText => 'OR';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Apple';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get logInText => 'Log In';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get signInSubtitle => 'Sign in to your account to continue';

  @override
  String get securePrivate => 'Secure & Private';

  @override
  String get securePrivateDesc =>
      'Your food data is encrypted and never shared without permission.';

  @override
  String get termsPrivacyText =>
      'BY SIGNING UP, YOU AGREE TO OUR TERMS OF SERVICE & PRIVACY POLICY';

  @override
  String get enterFullNameError => 'Please enter your full name.';

  @override
  String get enterEmailPassError => 'Please enter your email and password.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get invalidEmailError => 'Please enter a valid email address.';

  @override
  String get emailInUseError =>
      'This email is already registered. Please log in.';

  @override
  String get weakPasswordError => 'Password must be at least 6 characters.';

  @override
  String get incorrectEmailPassError =>
      'Incorrect email or password. Please try again.';

  @override
  String get accountDisabledError =>
      'This account has been disabled. Contact support.';

  @override
  String get tooManyRequestsError =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get myAllergies => 'My Allergies';

  @override
  String get addNewAllergy => 'Add New Allergy';

  @override
  String get safetyAlerts => 'Safety Alerts';

  @override
  String get proximityAlerts => 'Proximity Alerts';

  @override
  String get proximityAlertsDesc => 'Notify when near safe stores';

  @override
  String get productRecalls => 'Product Recalls';

  @override
  String get productRecallsDesc => 'Alerts for your saved allergies';

  @override
  String get account => 'Account';

  @override
  String get logoutConfirmTitle => 'Log Out';

  @override
  String get logoutConfirmMessage => 'Are you sure you want to log out?';

  @override
  String get logOutText => 'Log Out';

  @override
  String get noSavedItemsTitle => 'No saved items yet';

  @override
  String get noSavedItemsDesc =>
      'Save your favorite safe stores and products to find them easily later.';

  @override
  String get startExploring => 'Start Exploring';

  @override
  String get stores => 'Stores';

  @override
  String get products => 'Products';

  @override
  String get savedRestaurants => 'Favorite Stores';

  @override
  String get savedProducts => 'Saved Products';

  @override
  String get noSavedRestaurants => 'No saved stores yet';

  @override
  String get noSavedProducts => 'No saved products yet';

  @override
  String get storeDetails => 'Store Details';

  @override
  String get openNow => 'Open Now';

  @override
  String get directions => 'Directions';

  @override
  String get filterBy => 'Filter by';

  @override
  String get documentedSafeItems => 'Documented Safe Items';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get safe => 'Safe';

  @override
  String get areDetailsIncorrect => 'Are these details incorrect?';

  @override
  String get reportIncorrectItem => 'Report incorrect item';

  @override
  String get editAllergies => 'Edit Allergies';

  @override
  String get onboarding => 'Onboarding';

  @override
  String get whatAreYouAllergicTo => 'What are you allergic to?';

  @override
  String get selectAppliedDesc =>
      'Select all that apply. This helps us filter safe food options for you.';

  @override
  String get searchAllergies => 'Search allergies';

  @override
  String get save => 'Save';

  @override
  String get updateAllergyProfileLater =>
      'You can always update your allergy profile in the app settings later.';

  @override
  String get allergies => 'Allergies';

  @override
  String get notSafeForYou => 'NOT SAFE FOR YOU';

  @override
  String containsAllergen(Object allergen) {
    return 'Contains $allergen';
  }

  @override
  String get directionsGoogleMaps => 'Directions (Google Maps)';

  @override
  String get safeForAllergy => 'Safe for Allergy';

  @override
  String get followUs => 'Follow us';

  @override
  String verifiedItemsCount(int count) {
    return '$count verified items';
  }
}
