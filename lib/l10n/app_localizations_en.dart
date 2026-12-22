// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'حساسية آمنة';

  @override
  String helloName(Object name) {
    return 'Hello $name';
  }

  @override
  String get guestGreeting => 'Welcome Guest';

  @override
  String profileSafePercentage(Object percentage) {
    return 'Your profile is $percentage% safe';
  }

  @override
  String get scanNow => 'Scan Now';

  @override
  String get scanNowDesc =>
      'Instantly check if a product is safe for your allergy profile.';

  @override
  String get openScanner => 'Open Scanner';

  @override
  String get allergyProfile => 'Your Allergy Profile';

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
  String get shellfishFree => 'Shellfish Free';

  @override
  String get eggsFree => 'Egg Free';

  @override
  String get other => 'Other';

  @override
  String get add => 'Add';

  @override
  String get recommendedForYou => 'Recommended for you';

  @override
  String get seeAll => 'See All';

  @override
  String get latestTips => 'Resources';

  @override
  String get noResources => 'No resources available currently';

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
  String get onboardingProfileTitle => 'Start with your allergies';

  @override
  String get onboardingProfileDescription =>
      'Choose your allergens to personalize the information you see when you scan products and browse menus.';

  @override
  String get onboardingScanTitle => 'Scan a product barcode';

  @override
  String get onboardingScanDescription =>
      'Compare available product information with your allergy profile, then check the label before you buy.';

  @override
  String get onboardingDirectoryTitle => 'Explore places to eat';

  @override
  String get onboardingDirectoryDescription =>
      'Browse restaurants and shops, review menu information, and ask staff about your allergens.';

  @override
  String get scanProduct => 'Scan Product';

  @override
  String get positionBarcode => 'Position barcode inside frame';

  @override
  String get goodLighting => 'Good lighting';

  @override
  String get stayCentered => 'Stay centered';

  @override
  String get safeForYou => 'SAFE FOR YOU';

  @override
  String get peanutFree => 'Peanut Free';

  @override
  String get organicAlmondMilk => 'Organic Almond Milk';

  @override
  String get pureNatureFoods => 'Pure Nature Foods • 1L';

  @override
  String get calories => 'Calories';

  @override
  String get sugar => 'Sugar';

  @override
  String get fats => 'Fats';

  @override
  String get viewFullIngredientList => 'View full ingredient list';

  @override
  String get history => 'History';

  @override
  String get cameraPermission => 'Camera Permission';

  @override
  String get cameraPermissionRequired =>
      'Camera permission is required to scan product barcodes for allergen detection. Please enable it in your device settings.';

  @override
  String get settings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get safePlacesFinder => 'Safe Places Finder';

  @override
  String get searchSafeRestaurants => 'Search safe shops or stores';

  @override
  String get nutFree => 'Nut Free';

  @override
  String get glutenFree => 'Gluten Free';

  @override
  String get dairyFree => 'Dairy Free';

  @override
  String get nearbySafeChoices => 'Nearby safe choices';

  @override
  String get safeFoodVerified => 'Safe food verified';

  @override
  String get viewDetails => 'View Details';

  @override
  String get viewMap => 'View Map';

  @override
  String get createAccount => 'Create Your Account';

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
      'By signing up, you agree to our Terms of Service and Privacy Policy';

  @override
  String get enterFullNameError => 'Please enter your full name.';

  @override
  String get enterEmailPassError => 'Please enter email and password.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get invalidEmailError => 'Please enter a valid email.';

  @override
  String get emailInUseError =>
      'This email is already registered. Please login.';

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
      'Too many requests. Please wait a moment and try again.';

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
  String get proximityAlertsDesc => 'Alert when near safe stores';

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
  String get noSavedItemsTitle => 'No items saved yet';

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
  String get savedRestaurants => 'Saved Stores';

  @override
  String get savedProducts => 'Saved Products';

  @override
  String get noSavedRestaurants => 'No stores saved yet';

  @override
  String get noSavedProducts => 'No products saved yet';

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
      'Select all that apply. This helps us show safe food options for you.';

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

  @override
  String get productDetails => 'Product Details';

  @override
  String get freeFromIngredients => 'Free from following ingredients';

  @override
  String get aboutProduct => 'About Product';

  @override
  String get certifiedOrganic => 'Certified Organic';

  @override
  String get kcal => 'kcal';

  @override
  String get grams => 'g';

  @override
  String get addToShoppingList => 'Add to shopping list';

  @override
  String get scanAnotherProduct => 'Scan another product';

  @override
  String get certifiedSafe => 'Certified Safe';

  @override
  String get nutsFree => 'Nuts free';

  @override
  String get soyFree => 'Soy free';

  @override
  String get category => 'Category';

  @override
  String get availableAt => 'Available at';

  @override
  String get viewStore => 'View Store';

  @override
  String get noProducts => 'No products currently';

  @override
  String get branchesAddresses => 'Branches Addresses';

  @override
  String get education => 'EDUCATION';

  @override
  String get readArticle => 'Read Article';

  @override
  String get showMore => 'Show More';

  @override
  String get showLess => 'Show Less';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsAndPrivacy => 'Terms & Privacy';

  @override
  String get privacyIsOurSafety => 'Privacy is Our Safety';

  @override
  String get privacyCommitment => 'We are committed to protecting your data';

  @override
  String get privacyIntro =>
      'At حساسية آمنة, we consider your health data part of your sacred privacy. This app is designed to be a safe \'urban haven\' where you can discover food and products without worry. This policy explains how we collect, use, and protect your information.';

  @override
  String get dataCollection => 'Data Collection';

  @override
  String get dataCollectionDesc =>
      'We collect information you provide directly to us, such as your allergy profile, to provide a personalized experience. We do not collect any data unnecessary for the core operation of the app.';

  @override
  String get profileInfo => 'Personal Profile Information';

  @override
  String get allergyLists => 'Allergy Lists & Prohibited Ingredients';

  @override
  String get scanHistoryLocal => 'Scan History (Local only)';

  @override
  String get dataUsage => 'Data Usage';

  @override
  String get dataUsageDesc =>
      'We use your data to improve the accuracy of our allergen detection algorithms and customize instant alerts for you when scanning products.';

  @override
  String get dataSecurity => 'Data Security';

  @override
  String get dataSecurityDesc =>
      'We implement end-to-end encryption for all sensitive data. Your information is stored on protected servers that adhere to the highest global cybersecurity standards.';

  @override
  String get legalRights => 'Your Legal Rights';

  @override
  String get legalRightsDesc =>
      'You have the full right to access your data, correct it, or request its permanent deletion from our systems at any time. We believe in user ownership of their data.';

  @override
  String get requestDataReport => 'Request Data Report';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get productNotFound => 'Product not found';

  @override
  String get errorFetchingProduct => 'Error fetching product data';

  @override
  String get noAllergyInfo => 'No allergy information available';

  @override
  String get noDescriptionAvailable =>
      'No description available for this product';

  @override
  String get notOrganic => 'Standard Product';

  @override
  String get openFoodFactsDowntime =>
      'Open Food Facts servers are currently busy or undergoing maintenance. Please try again in a moment.';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirmTitle => 'Delete Account?';

  @override
  String get deleteAccountConfirmMessage =>
      'Are you sure you want to permanently delete your account and all associated data? This action cannot be undone.';

  @override
  String get deleteAccountError =>
      'Failed to delete account. You may need to log out and sign back in to re-authenticate first.';

  @override
  String get determineAllergyTypes => 'Determine Allergy Types';

  @override
  String get determineAllergyTypesDesc =>
      'Select the allergens that concern you to customize your experience and ensure your food and daily safety.';

  @override
  String get foodAllergy => 'Food Allergy (The Nine Allergens)';

  @override
  String get environmentalAllergy => 'Environmental';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get wheat => 'Wheat Allergy';

  @override
  String get celiacGluten => 'Celiac Disease (Gluten)';

  @override
  String get milkAllergy => 'Milk Allergy';

  @override
  String get eggAllergy => 'Egg Allergy';

  @override
  String get fish => 'Fish';

  @override
  String get sesame => 'Sesame';

  @override
  String get mustard => 'Mustard';

  @override
  String get celery => 'Celery';

  @override
  String get lupin => 'Lupin';

  @override
  String get sulfites => 'Sulfites';

  @override
  String get dustMites => 'Dust Mites';

  @override
  String get pollen => 'Pollen';

  @override
  String get animalDander => 'Animal Dander';

  @override
  String get mold => 'Mold';

  @override
  String get environmentalStatus => 'Environmental Status';

  @override
  String get sunny => 'Sunny';

  @override
  String humidity(int percentage) {
    return 'Humidity: $percentage%';
  }

  @override
  String get dustAlert =>
      'Warning: Dust level is high today. Please be careful.';

  @override
  String get pollenAlert =>
      'Warning: Pollen level is high today in your area. Please be careful.';

  @override
  String get moldAlert =>
      'Warning: Mold spores level is high today in your area. Please be careful.';

  @override
  String get noEnvironmentalAlert =>
      'Conditions are great for outdoor activities today.';

  @override
  String get pollenRiskVeryLow => 'Very Low';

  @override
  String get pollenRiskLow => 'Low';

  @override
  String get pollenRiskModerate => 'Moderate';

  @override
  String get pollenRiskHigh => 'High';

  @override
  String get pollenRiskVeryHigh => 'Very High';

  @override
  String get pollenTypeTree => 'Tree Pollen';

  @override
  String get pollenTypeGrass => 'Grass Pollen';

  @override
  String get pollenTypeWeed => 'Weed Pollen';

  @override
  String get healthRecommendations => 'Health Advice';

  @override
  String get pollenDetailsTitle => 'Pollen & Air Forecast';

  @override
  String get pollenIndex => 'Pollen Index';
}
