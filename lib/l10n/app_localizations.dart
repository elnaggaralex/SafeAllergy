import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'حساسية آمنة'**
  String get appTitle;

  /// No description provided for @helloName.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}'**
  String helloName(Object name);

  /// No description provided for @guestGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome Guest'**
  String get guestGreeting;

  /// No description provided for @profileSafePercentage.
  ///
  /// In en, this message translates to:
  /// **'Your profile is {percentage}% safe'**
  String profileSafePercentage(Object percentage);

  /// No description provided for @scanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan Now'**
  String get scanNow;

  /// No description provided for @scanNowDesc.
  ///
  /// In en, this message translates to:
  /// **'Instantly check if a product is safe for your allergy profile.'**
  String get scanNowDesc;

  /// No description provided for @openScanner.
  ///
  /// In en, this message translates to:
  /// **'Open Scanner'**
  String get openScanner;

  /// No description provided for @allergyProfile.
  ///
  /// In en, this message translates to:
  /// **'Your Allergy Profile'**
  String get allergyProfile;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @peanuts.
  ///
  /// In en, this message translates to:
  /// **'Peanuts'**
  String get peanuts;

  /// No description provided for @dairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get dairy;

  /// No description provided for @eggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get eggs;

  /// No description provided for @shellfish.
  ///
  /// In en, this message translates to:
  /// **'Shellfish'**
  String get shellfish;

  /// No description provided for @soy.
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get soy;

  /// No description provided for @treeNuts.
  ///
  /// In en, this message translates to:
  /// **'Tree Nuts'**
  String get treeNuts;

  /// No description provided for @gluten.
  ///
  /// In en, this message translates to:
  /// **'Gluten'**
  String get gluten;

  /// No description provided for @shellfishFree.
  ///
  /// In en, this message translates to:
  /// **'Shellfish Free'**
  String get shellfishFree;

  /// No description provided for @eggsFree.
  ///
  /// In en, this message translates to:
  /// **'Egg Free'**
  String get eggsFree;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @recommendedForYou.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get recommendedForYou;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @latestTips.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get latestTips;

  /// No description provided for @noResources.
  ///
  /// In en, this message translates to:
  /// **'No resources available currently'**
  String get noResources;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @eatWithConfidence.
  ///
  /// In en, this message translates to:
  /// **'Eat with Confidence'**
  String get eatWithConfidence;

  /// No description provided for @onboardingProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Start with your allergies'**
  String get onboardingProfileTitle;

  /// No description provided for @onboardingProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose your allergens to personalize the information you see when you scan products and browse menus.'**
  String get onboardingProfileDescription;

  /// No description provided for @onboardingScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a product barcode'**
  String get onboardingScanTitle;

  /// No description provided for @onboardingScanDescription.
  ///
  /// In en, this message translates to:
  /// **'Compare available product information with your allergy profile, then check the label before you buy.'**
  String get onboardingScanDescription;

  /// No description provided for @onboardingDirectoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore places to eat'**
  String get onboardingDirectoryTitle;

  /// No description provided for @onboardingDirectoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Browse restaurants and shops, review menu information, and ask staff about your allergens.'**
  String get onboardingDirectoryDescription;

  /// No description provided for @scanProduct.
  ///
  /// In en, this message translates to:
  /// **'Scan Product'**
  String get scanProduct;

  /// No description provided for @positionBarcode.
  ///
  /// In en, this message translates to:
  /// **'Position barcode inside frame'**
  String get positionBarcode;

  /// No description provided for @goodLighting.
  ///
  /// In en, this message translates to:
  /// **'Good lighting'**
  String get goodLighting;

  /// No description provided for @stayCentered.
  ///
  /// In en, this message translates to:
  /// **'Stay centered'**
  String get stayCentered;

  /// No description provided for @safeForYou.
  ///
  /// In en, this message translates to:
  /// **'SAFE FOR YOU'**
  String get safeForYou;

  /// No description provided for @peanutFree.
  ///
  /// In en, this message translates to:
  /// **'Peanut Free'**
  String get peanutFree;

  /// No description provided for @organicAlmondMilk.
  ///
  /// In en, this message translates to:
  /// **'Organic Almond Milk'**
  String get organicAlmondMilk;

  /// No description provided for @pureNatureFoods.
  ///
  /// In en, this message translates to:
  /// **'Pure Nature Foods • 1L'**
  String get pureNatureFoods;

  /// No description provided for @calories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get calories;

  /// No description provided for @sugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugar;

  /// No description provided for @fats.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get fats;

  /// No description provided for @viewFullIngredientList.
  ///
  /// In en, this message translates to:
  /// **'View full ingredient list'**
  String get viewFullIngredientList;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @cameraPermission.
  ///
  /// In en, this message translates to:
  /// **'Camera Permission'**
  String get cameraPermission;

  /// No description provided for @cameraPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is required to scan product barcodes for allergen detection. Please enable it in your device settings.'**
  String get cameraPermissionRequired;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @safePlacesFinder.
  ///
  /// In en, this message translates to:
  /// **'Safe Places Finder'**
  String get safePlacesFinder;

  /// No description provided for @searchSafeRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Search safe shops or stores'**
  String get searchSafeRestaurants;

  /// No description provided for @nutFree.
  ///
  /// In en, this message translates to:
  /// **'Nut Free'**
  String get nutFree;

  /// No description provided for @glutenFree.
  ///
  /// In en, this message translates to:
  /// **'Gluten Free'**
  String get glutenFree;

  /// No description provided for @dairyFree.
  ///
  /// In en, this message translates to:
  /// **'Dairy Free'**
  String get dairyFree;

  /// No description provided for @nearbySafeChoices.
  ///
  /// In en, this message translates to:
  /// **'Nearby safe choices'**
  String get nearbySafeChoices;

  /// No description provided for @safeFoodVerified.
  ///
  /// In en, this message translates to:
  /// **'Safe food verified'**
  String get safeFoodVerified;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @viewMap.
  ///
  /// In en, this message translates to:
  /// **'View Map'**
  String get viewMap;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get createAccount;

  /// No description provided for @joinCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join our community to ensure your food is always safe.'**
  String get joinCommunity;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get fullNameHint;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailPlaceholder;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @orText.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get orText;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @logInText.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logInText;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account to continue'**
  String get signInSubtitle;

  /// No description provided for @securePrivate.
  ///
  /// In en, this message translates to:
  /// **'Secure & Private'**
  String get securePrivate;

  /// No description provided for @securePrivateDesc.
  ///
  /// In en, this message translates to:
  /// **'Your food data is encrypted and never shared without permission.'**
  String get securePrivateDesc;

  /// No description provided for @termsPrivacyText.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you agree to our Terms of Service and Privacy Policy'**
  String get termsPrivacyText;

  /// No description provided for @enterFullNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get enterFullNameError;

  /// No description provided for @enterEmailPassError.
  ///
  /// In en, this message translates to:
  /// **'Please enter email and password.'**
  String get enterEmailPassError;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email.'**
  String get invalidEmailError;

  /// No description provided for @emailInUseError.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. Please login.'**
  String get emailInUseError;

  /// No description provided for @weakPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get weakPasswordError;

  /// No description provided for @incorrectEmailPassError.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password. Please try again.'**
  String get incorrectEmailPassError;

  /// No description provided for @accountDisabledError.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled. Contact support.'**
  String get accountDisabledError;

  /// No description provided for @tooManyRequestsError.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get tooManyRequestsError;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @myAllergies.
  ///
  /// In en, this message translates to:
  /// **'My Allergies'**
  String get myAllergies;

  /// No description provided for @addNewAllergy.
  ///
  /// In en, this message translates to:
  /// **'Add New Allergy'**
  String get addNewAllergy;

  /// No description provided for @safetyAlerts.
  ///
  /// In en, this message translates to:
  /// **'Safety Alerts'**
  String get safetyAlerts;

  /// No description provided for @proximityAlerts.
  ///
  /// In en, this message translates to:
  /// **'Proximity Alerts'**
  String get proximityAlerts;

  /// No description provided for @proximityAlertsDesc.
  ///
  /// In en, this message translates to:
  /// **'Alert when near safe stores'**
  String get proximityAlertsDesc;

  /// No description provided for @productRecalls.
  ///
  /// In en, this message translates to:
  /// **'Product Recalls'**
  String get productRecalls;

  /// No description provided for @productRecallsDesc.
  ///
  /// In en, this message translates to:
  /// **'Alerts for your saved allergies'**
  String get productRecallsDesc;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmMessage;

  /// No description provided for @logOutText.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOutText;

  /// No description provided for @noSavedItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'No items saved yet'**
  String get noSavedItemsTitle;

  /// No description provided for @noSavedItemsDesc.
  ///
  /// In en, this message translates to:
  /// **'Save your favorite safe stores and products to find them easily later.'**
  String get noSavedItemsDesc;

  /// No description provided for @startExploring.
  ///
  /// In en, this message translates to:
  /// **'Start Exploring'**
  String get startExploring;

  /// No description provided for @stores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get stores;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @savedRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Saved Stores'**
  String get savedRestaurants;

  /// No description provided for @savedProducts.
  ///
  /// In en, this message translates to:
  /// **'Saved Products'**
  String get savedProducts;

  /// No description provided for @noSavedRestaurants.
  ///
  /// In en, this message translates to:
  /// **'No stores saved yet'**
  String get noSavedRestaurants;

  /// No description provided for @noSavedProducts.
  ///
  /// In en, this message translates to:
  /// **'No products saved yet'**
  String get noSavedProducts;

  /// No description provided for @storeDetails.
  ///
  /// In en, this message translates to:
  /// **'Store Details'**
  String get storeDetails;

  /// No description provided for @openNow.
  ///
  /// In en, this message translates to:
  /// **'Open Now'**
  String get openNow;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @filterBy.
  ///
  /// In en, this message translates to:
  /// **'Filter by'**
  String get filterBy;

  /// No description provided for @documentedSafeItems.
  ///
  /// In en, this message translates to:
  /// **'Documented Safe Items'**
  String get documentedSafeItems;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @safe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get safe;

  /// No description provided for @areDetailsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Are these details incorrect?'**
  String get areDetailsIncorrect;

  /// No description provided for @reportIncorrectItem.
  ///
  /// In en, this message translates to:
  /// **'Report incorrect item'**
  String get reportIncorrectItem;

  /// No description provided for @editAllergies.
  ///
  /// In en, this message translates to:
  /// **'Edit Allergies'**
  String get editAllergies;

  /// No description provided for @onboarding.
  ///
  /// In en, this message translates to:
  /// **'Onboarding'**
  String get onboarding;

  /// No description provided for @whatAreYouAllergicTo.
  ///
  /// In en, this message translates to:
  /// **'What are you allergic to?'**
  String get whatAreYouAllergicTo;

  /// No description provided for @selectAppliedDesc.
  ///
  /// In en, this message translates to:
  /// **'Select all that apply. This helps us show safe food options for you.'**
  String get selectAppliedDesc;

  /// No description provided for @searchAllergies.
  ///
  /// In en, this message translates to:
  /// **'Search allergies'**
  String get searchAllergies;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @updateAllergyProfileLater.
  ///
  /// In en, this message translates to:
  /// **'You can always update your allergy profile in the app settings later.'**
  String get updateAllergyProfileLater;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @notSafeForYou.
  ///
  /// In en, this message translates to:
  /// **'NOT SAFE FOR YOU'**
  String get notSafeForYou;

  /// No description provided for @containsAllergen.
  ///
  /// In en, this message translates to:
  /// **'Contains {allergen}'**
  String containsAllergen(Object allergen);

  /// No description provided for @directionsGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Directions (Google Maps)'**
  String get directionsGoogleMaps;

  /// No description provided for @safeForAllergy.
  ///
  /// In en, this message translates to:
  /// **'Safe for Allergy'**
  String get safeForAllergy;

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'Follow us'**
  String get followUs;

  /// No description provided for @verifiedItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} verified items'**
  String verifiedItemsCount(int count);

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// No description provided for @freeFromIngredients.
  ///
  /// In en, this message translates to:
  /// **'Free from following ingredients'**
  String get freeFromIngredients;

  /// No description provided for @aboutProduct.
  ///
  /// In en, this message translates to:
  /// **'About Product'**
  String get aboutProduct;

  /// No description provided for @certifiedOrganic.
  ///
  /// In en, this message translates to:
  /// **'Certified Organic'**
  String get certifiedOrganic;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcal;

  /// No description provided for @grams.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get grams;

  /// No description provided for @addToShoppingList.
  ///
  /// In en, this message translates to:
  /// **'Add to shopping list'**
  String get addToShoppingList;

  /// No description provided for @scanAnotherProduct.
  ///
  /// In en, this message translates to:
  /// **'Scan another product'**
  String get scanAnotherProduct;

  /// No description provided for @certifiedSafe.
  ///
  /// In en, this message translates to:
  /// **'Certified Safe'**
  String get certifiedSafe;

  /// No description provided for @nutsFree.
  ///
  /// In en, this message translates to:
  /// **'Nuts free'**
  String get nutsFree;

  /// No description provided for @soyFree.
  ///
  /// In en, this message translates to:
  /// **'Soy free'**
  String get soyFree;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @availableAt.
  ///
  /// In en, this message translates to:
  /// **'Available at'**
  String get availableAt;

  /// No description provided for @viewStore.
  ///
  /// In en, this message translates to:
  /// **'View Store'**
  String get viewStore;

  /// No description provided for @noProducts.
  ///
  /// In en, this message translates to:
  /// **'No products currently'**
  String get noProducts;

  /// No description provided for @branchesAddresses.
  ///
  /// In en, this message translates to:
  /// **'Branches Addresses'**
  String get branchesAddresses;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'EDUCATION'**
  String get education;

  /// No description provided for @readArticle.
  ///
  /// In en, this message translates to:
  /// **'Read Article'**
  String get readArticle;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show Less'**
  String get showLess;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy'**
  String get termsAndPrivacy;

  /// No description provided for @privacyIsOurSafety.
  ///
  /// In en, this message translates to:
  /// **'Privacy is Our Safety'**
  String get privacyIsOurSafety;

  /// No description provided for @privacyCommitment.
  ///
  /// In en, this message translates to:
  /// **'We are committed to protecting your data'**
  String get privacyCommitment;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'At حساسية آمنة, we consider your health data part of your sacred privacy. This app is designed to be a safe \'urban haven\' where you can discover food and products without worry. This policy explains how we collect, use, and protect your information.'**
  String get privacyIntro;

  /// No description provided for @dataCollection.
  ///
  /// In en, this message translates to:
  /// **'Data Collection'**
  String get dataCollection;

  /// No description provided for @dataCollectionDesc.
  ///
  /// In en, this message translates to:
  /// **'We collect information you provide directly to us, such as your allergy profile, to provide a personalized experience. We do not collect any data unnecessary for the core operation of the app.'**
  String get dataCollectionDesc;

  /// No description provided for @profileInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Profile Information'**
  String get profileInfo;

  /// No description provided for @allergyLists.
  ///
  /// In en, this message translates to:
  /// **'Allergy Lists & Prohibited Ingredients'**
  String get allergyLists;

  /// No description provided for @scanHistoryLocal.
  ///
  /// In en, this message translates to:
  /// **'Scan History (Local only)'**
  String get scanHistoryLocal;

  /// No description provided for @dataUsage.
  ///
  /// In en, this message translates to:
  /// **'Data Usage'**
  String get dataUsage;

  /// No description provided for @dataUsageDesc.
  ///
  /// In en, this message translates to:
  /// **'We use your data to improve the accuracy of our allergen detection algorithms and customize instant alerts for you when scanning products.'**
  String get dataUsageDesc;

  /// No description provided for @dataSecurity.
  ///
  /// In en, this message translates to:
  /// **'Data Security'**
  String get dataSecurity;

  /// No description provided for @dataSecurityDesc.
  ///
  /// In en, this message translates to:
  /// **'We implement end-to-end encryption for all sensitive data. Your information is stored on protected servers that adhere to the highest global cybersecurity standards.'**
  String get dataSecurityDesc;

  /// No description provided for @legalRights.
  ///
  /// In en, this message translates to:
  /// **'Your Legal Rights'**
  String get legalRights;

  /// No description provided for @legalRightsDesc.
  ///
  /// In en, this message translates to:
  /// **'You have the full right to access your data, correct it, or request its permanent deletion from our systems at any time. We believe in user ownership of their data.'**
  String get legalRightsDesc;

  /// No description provided for @requestDataReport.
  ///
  /// In en, this message translates to:
  /// **'Request Data Report'**
  String get requestDataReport;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get productNotFound;

  /// No description provided for @errorFetchingProduct.
  ///
  /// In en, this message translates to:
  /// **'Error fetching product data'**
  String get errorFetchingProduct;

  /// No description provided for @noAllergyInfo.
  ///
  /// In en, this message translates to:
  /// **'No allergy information available'**
  String get noAllergyInfo;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'No description available for this product'**
  String get noDescriptionAvailable;

  /// No description provided for @notOrganic.
  ///
  /// In en, this message translates to:
  /// **'Standard Product'**
  String get notOrganic;

  /// No description provided for @openFoodFactsDowntime.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts servers are currently busy or undergoing maintenance. Please try again in a moment.'**
  String get openFoodFactsDowntime;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete your account and all associated data? This action cannot be undone.'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @deleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account. You may need to log out and sign back in to re-authenticate first.'**
  String get deleteAccountError;

  /// No description provided for @determineAllergyTypes.
  ///
  /// In en, this message translates to:
  /// **'Determine Allergy Types'**
  String get determineAllergyTypes;

  /// No description provided for @determineAllergyTypesDesc.
  ///
  /// In en, this message translates to:
  /// **'Select the allergens that concern you to customize your experience and ensure your food and daily safety.'**
  String get determineAllergyTypesDesc;

  /// No description provided for @foodAllergy.
  ///
  /// In en, this message translates to:
  /// **'Food Allergy (The Nine Allergens)'**
  String get foodAllergy;

  /// No description provided for @environmentalAllergy.
  ///
  /// In en, this message translates to:
  /// **'Environmental'**
  String get environmentalAllergy;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @wheat.
  ///
  /// In en, this message translates to:
  /// **'Wheat Allergy'**
  String get wheat;

  /// No description provided for @celiacGluten.
  ///
  /// In en, this message translates to:
  /// **'Celiac Disease (Gluten)'**
  String get celiacGluten;

  /// No description provided for @milkAllergy.
  ///
  /// In en, this message translates to:
  /// **'Milk Allergy'**
  String get milkAllergy;

  /// No description provided for @eggAllergy.
  ///
  /// In en, this message translates to:
  /// **'Egg Allergy'**
  String get eggAllergy;

  /// No description provided for @fish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get fish;

  /// No description provided for @sesame.
  ///
  /// In en, this message translates to:
  /// **'Sesame'**
  String get sesame;

  /// No description provided for @mustard.
  ///
  /// In en, this message translates to:
  /// **'Mustard'**
  String get mustard;

  /// No description provided for @celery.
  ///
  /// In en, this message translates to:
  /// **'Celery'**
  String get celery;

  /// No description provided for @lupin.
  ///
  /// In en, this message translates to:
  /// **'Lupin'**
  String get lupin;

  /// No description provided for @sulfites.
  ///
  /// In en, this message translates to:
  /// **'Sulfites'**
  String get sulfites;

  /// No description provided for @dustMites.
  ///
  /// In en, this message translates to:
  /// **'Dust Mites'**
  String get dustMites;

  /// No description provided for @pollen.
  ///
  /// In en, this message translates to:
  /// **'Pollen'**
  String get pollen;

  /// No description provided for @animalDander.
  ///
  /// In en, this message translates to:
  /// **'Animal Dander'**
  String get animalDander;

  /// No description provided for @mold.
  ///
  /// In en, this message translates to:
  /// **'Mold'**
  String get mold;

  /// No description provided for @environmentalStatus.
  ///
  /// In en, this message translates to:
  /// **'Environmental Status'**
  String get environmentalStatus;

  /// No description provided for @sunny.
  ///
  /// In en, this message translates to:
  /// **'Sunny'**
  String get sunny;

  /// No description provided for @humidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity: {percentage}%'**
  String humidity(int percentage);

  /// No description provided for @dustAlert.
  ///
  /// In en, this message translates to:
  /// **'Warning: Dust level is high today. Please be careful.'**
  String get dustAlert;

  /// No description provided for @pollenAlert.
  ///
  /// In en, this message translates to:
  /// **'Warning: Pollen level is high today in your area. Please be careful.'**
  String get pollenAlert;

  /// No description provided for @moldAlert.
  ///
  /// In en, this message translates to:
  /// **'Warning: Mold spores level is high today in your area. Please be careful.'**
  String get moldAlert;

  /// No description provided for @noEnvironmentalAlert.
  ///
  /// In en, this message translates to:
  /// **'Conditions are great for outdoor activities today.'**
  String get noEnvironmentalAlert;

  /// No description provided for @pollenRiskVeryLow.
  ///
  /// In en, this message translates to:
  /// **'Very Low'**
  String get pollenRiskVeryLow;

  /// No description provided for @pollenRiskLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get pollenRiskLow;

  /// No description provided for @pollenRiskModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get pollenRiskModerate;

  /// No description provided for @pollenRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get pollenRiskHigh;

  /// No description provided for @pollenRiskVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very High'**
  String get pollenRiskVeryHigh;

  /// No description provided for @pollenTypeTree.
  ///
  /// In en, this message translates to:
  /// **'Tree Pollen'**
  String get pollenTypeTree;

  /// No description provided for @pollenTypeGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass Pollen'**
  String get pollenTypeGrass;

  /// No description provided for @pollenTypeWeed.
  ///
  /// In en, this message translates to:
  /// **'Weed Pollen'**
  String get pollenTypeWeed;

  /// No description provided for @healthRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Health Advice'**
  String get healthRecommendations;

  /// No description provided for @pollenDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pollen & Air Forecast'**
  String get pollenDetailsTitle;

  /// No description provided for @pollenIndex.
  ///
  /// In en, this message translates to:
  /// **'Pollen Index'**
  String get pollenIndex;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
