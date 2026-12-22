# SafeAllergy

SafeAllergy is a Flutter app for people managing food allergies in Egypt. It supports allergy profiles, barcode lookups, restaurant and shop discovery, saved items, and Arabic and English translations.

The app is under development. Product and menu information can be incomplete or outdated. Users should check product labels and discuss allergens and cross-contact with venue staff. Environmental allergy features are currently disabled by a feature flag.

## Prerequisites

| Component | Used for |
| --- | --- |
| Flutter stable with Dart 3.10.7 or later | App development and Flutter tests |
| Android Studio, Android SDK, and JDK 17 | Android development and the release workflow |
| macOS, Xcode, and CocoaPods | iOS development. The Runner target currently requires iOS 17.6 or later |
| Node.js 22 or later | Firebase CLI and rules test tooling |
| Java 25 or later | Firestore emulator tests with the pinned Firebase CLI |

Check your Flutter installation and available devices.

```sh
flutter doctor -v
flutter devices
```

## Install the project

```sh
git clone https://github.com/elnaggaralex/SafeAllergy.git
cd SafeAllergy
flutter pub get
```

Complete the Firebase setup below before launching the app. Startup initializes Firebase using `lib/firebase_options.dart`.

## Configure Firebase

### 1. Create a development project

In the Firebase console, create your own project and register the platforms you intend to run. Replace `YOUR_PROJECT_ID` in commands below with that project's ID.

| Platform | Current application identifier | Source |
| --- | --- | --- |
| Android | `com.safe-allergy.app` | `applicationId` in `android/app/build.gradle.kts` |
| iOS | `com.safe-allergy.app` | Runner bundle identifier in Xcode |

Use identifiers matching your local native targets. If you choose different identifiers, update those targets before generating Firebase configuration.

In your Firebase project, enable Authentication's Email/Password provider and create a Cloud Firestore database. Choose the database location appropriate for your development project. The app's guest flow stores its preferences locally, so enabling Firebase Anonymous Authentication is optional.

The current profile implementation stores image data in the user's Firestore document. Cloud Storage setup is needed when adding a flow that uploads files to Storage.

### 2. Install the configuration tools

```sh
npm install --global firebase-tools
dart pub global activate flutterfire_cli
firebase login
firebase projects:list
```

Ensure Dart's global executable directory is on your `PATH`. On macOS and Linux, this is typically `$HOME/.pub-cache/bin`. On Windows, use the directory printed by `dart pub global activate`.

Generate configuration for both mobile platforms, or select only the platform you are developing.

```sh
flutterfire configure --project=YOUR_PROJECT_ID --platforms=android,ios --out=lib/firebase_options.dart
```

Check that the generated configuration belongs to the same Firebase project across all platforms. FlutterFire creates the project-specific options used at startup. Platform configuration files can also be downloaded from the corresponding app's settings in the Firebase console. See the official [Flutter Firebase setup guide](https://firebase.google.com/docs/flutter/setup).

### 3. Verify local configuration files

| File | Purpose | How to obtain it |
| --- | --- | --- |
| `lib/firebase_options.dart` | Firebase startup options | Generate with `flutterfire configure` |
| `android/app/google-services.json` | Android Firebase app configuration | FlutterFire or the Firebase Android app settings |
| `ios/Runner/GoogleService-Info.plist` | iOS Firebase app configuration | FlutterFire or the Firebase Apple app settings |
| `.firebaserc` | Optional local Firebase project aliases | Configure through the Firebase CLI |

These files are ignored by Git. Existing developers retain their local copies. Contributors should generate configuration for their own project. Earlier repository history contains Firebase client identifiers belonging to an existing project.

The shared `firebase.json` defines Firestore rules, indexes, local emulator settings, and Hosting. FlutterFire may add a `flutter` section containing your project identifiers. Keep those generated identifiers local and review the diff before committing changes to the shared configuration. Deployment commands in this README select the target explicitly with `--project`.

### 4. Deploy rules to your development project

Review `firestore.rules` and `firestore.indexes.json`, then deploy them to your own development project.

```sh
firebase deploy --only firestore:rules,firestore:indexes --project YOUR_PROJECT_ID
```

The rules permit guest reads of `stores`, `products`, `resources`, and `allergies`. Both `stores/{storeId}/menu_items` and the legacy `stores/{storeId}/menuItems` support reads. Authenticated users can read and change only their own `users/{uid}` document. Client catalogue writes and unspecified paths are denied.

A new project has an empty catalogue. Import your development fixtures through a trusted Admin SDK process with appropriate IAM permissions. Use the seed definitions in `lib/core/utils/` as reference data. Their legacy client-side write helpers are denied by the deployed rules. Keep administrative credentials outside the Flutter app and version control.

## Configure Android

The Google Services Gradle plugin reads `android/app/google-services.json`. Confirm the file's Android package matches the target's `applicationId`.

Camera and location permissions are already declared in `android/app/src/main/AndroidManifest.xml`. Internet permission is currently declared in the debug and profile manifests. For release builds that use Firebase, barcode lookups, or remote images, add the following direct child of `<manifest>` to the main manifest.

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Use an Android emulator with camera support or a physical device for barcode scanning. Accept the camera and location permission prompts when exercising those features.

### Google OAuth configuration

The current authentication screen implements email/password sign-in. When implementing Google sign-in, enable the Google provider in Firebase Authentication, configure the project's OAuth consent settings, and register the debug and release signing fingerprints for your Android app.

Print the signing report from the Android directory.

```sh
cd android
./gradlew signingReport
cd ..
```

Add the relevant SHA-1 fingerprints in Firebase, and download the updated `google-services.json`. For Play-distributed builds, include the Play App Signing certificate fingerprint. Follow the official [Firebase Google sign-in configuration](https://firebase.google.com/docs/auth/flutter/federated-auth).

## Configure iOS

Install Pods and open the workspace.

```sh
cd ios
pod install
cd ..
open ios/Runner.xcworkspace
```

In Xcode, select the Runner target, set its bundle identifier to match the registered Firebase iOS app, and choose your own development team under Signing & Capabilities. Confirm `GoogleService-Info.plist` is included in the Runner target. The current Runner deployment target is iOS 17.6.

The repository includes Google OAuth metadata in `ios/Runner/Info.plist`. For your project's Google integration, replace it with the values from your generated plist.

| `ios/Runner/Info.plist` setting | Value from your `GoogleService-Info.plist` |
| --- | --- |
| `GIDClientID` | `CLIENT_ID` |
| Google entry in `CFBundleURLTypes` → `CFBundleURLSchemes` | `REVERSED_CLIENT_ID` |

The camera, photo library, and location usage descriptions are already present. Use a physical device to verify camera scanning. See the official [Apple Google sign-in setup](https://firebase.google.com/docs/auth/ios/google-signin).

## Optional Pollen API configuration

Environmental allergy features are controlled by `FeatureFlags.enableEnvironmentalAllergies` in `lib/core/config/feature_flags.dart`, currently `false`. To develop this feature, set that flag to `true`, enable the Pollen API in your Google Cloud project, configure its billing and quotas, and create a key restricted to the intended API and supported application restrictions.

Supply the key as a Dart build-time value.

```sh
flutter run --dart-define=GOOGLE_POLLEN_API_KEY=YOUR_POLLEN_API_KEY
```

For a release build, pass the same define to `flutter build apk`, `flutter build appbundle`, or `flutter build ipa`. Changing a Dart define requires restarting or rebuilding the app. The current release workflows need an explicit build-define addition when enabling this feature in CI.

Configuration is read through `String.fromEnvironment` in `lib/core/constants/api_constants.dart`. Supply values with `--dart-define` or `--dart-define-from-file`. The default key is a placeholder, and failed Pollen requests return fallback data. Build-time values can be extracted from distributed apps, so apply API restrictions and usage limits. The repo's ignore rules cover local `.env` files, while the app reads its configuration from Firebase files and Dart defines.

## Language configuration

`lib/main.dart` currently selects Arabic with `locale: const Locale('ar')`. Set it to `const Locale('en')` to develop in English, or remove that explicit locale to use the supported device locale. Translation sources are `lib/l10n/app_ar.arb` and `lib/l10n/app_en.arb`.

After editing translations, regenerate the localization files.

```sh
flutter gen-l10n
```

## Run the app

After generating your Firebase configuration and completing platform setup, select a device and start the app.

```sh
flutter devices
flutter run -d DEVICE_ID
```

Verify onboarding, guest allergy setup, email/password sign-up, and profile access. Catalogue screens populate after your project's fixture data is imported. The app currently connects to the hosted project in its generated configuration. The Firestore emulator command below runs isolated rules tests.

## Run checks without a live Firebase project

For unit tests and static analysis in a fresh checkout, copy the isolated example configuration.

```sh
cp config/firebase/firebase_options.dart.example lib/firebase_options.dart
flutter analyze
flutter test
```

This overwrites any existing local Dart configuration, so keep a backup if you have already generated your own options. Generate your project configuration again before running the app. The example contains isolated identifiers for analysis and tests.

### Test Firestore access rules

Install Node.js 22 or later and Java 25 or later. Set `JAVA_HOME` to the Java 25 installation when your default Android JDK is Java 17.

```sh
npm --prefix test/firestore_rules ci
npm --prefix test/firestore_rules test
```

The test command starts a Firestore emulator on localhost port 8080 using the `demo-safeallergy` project, runs the regression tests, and stops the emulator. The first run downloads the emulator. Tests cover guest catalogue access, both menu collection names, profile ownership, forbidden mutations, and default-denied paths.

## Configure release signing

### Android

Create or obtain your upload keystore and keep it in an ignored local path, such as `android/app/upload-keystore.jks`. Create the ignored file `android/key.properties` using your own values.

```properties
storeFile=upload-keystore.jks
storePassword=YOUR_KEYSTORE_PASSWORD
keyAlias=YOUR_UPLOAD_KEY_ALIAS
keyPassword=YOUR_UPLOAD_KEY_PASSWORD
```

`storeFile` is resolved relative to `android/app`. The current Gradle configuration falls back to the debug signing configuration when the release keystore file is absent. Before uploading to a store, provide the upload keystore and verify the signing report uses it.

```sh
flutter build appbundle --release
```

### iOS

Configure your own Apple team, distribution certificate, and provisioning profile in Xcode. For a local IPA export, update `teamID` in `ios/ExportOptions.plist` for your Apple team and use your own export settings.

```sh
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
```

### GitHub releases

The workflows use protected refs and separate `testflight` and `google-play` environments. Configure required reviewers, permitted deployment refs, and environment secrets before running a release. See [the release environment setup](docs/PUBLIC_ACCESS_REVIEW.md#release-environment-setup) for the complete secret list. Both environments restore `FIREBASE_OPTIONS_DART`; Android also restores `FIREBASE_ANDROID_JSON`, and iOS restores `FIREBASE_IOS_PLIST`.

## Setup troubleshooting

| Symptom | Configuration to check |
| --- | --- |
| Missing `firebase_options.dart` | Run FlutterFire configuration, or use the example for analysis and unit tests |
| Firebase startup or authentication fails | Verify all Firebase files belong to the same project and Email/Password authentication is enabled |
| Android reports no matching client | Match the Firebase Android package to Gradle's `applicationId` and refresh `google-services.json` |
| Firestore returns permission denied | Check the authenticated UID, requested path, target project, and deployed rules. Catalogue writes require a trusted process |
| Store or product screens are empty | Import fixtures into your own Firestore project |
| iOS signing or OAuth setup fails | Check the Xcode team, bundle identifier, Runner plist target membership, and project-specific client IDs |
| Release Android networking fails | Check the main manifest's internet permission and device connectivity |
| Pollen data stays at fallback values | Check the feature flag, build define, API enablement, billing, quotas, and connectivity |
| Rules tests request a newer Java runtime | Point `JAVA_HOME` to Java 25 or later |
| Emulator port 8080 is occupied | Stop the conflicting service before running the rules tests |

## Repository security and review

Pull requests run Flutter checks, Firestore rules tests, and secret scanning. See [SECURITY.md](SECURITY.md) for reporting security issues and [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance.

Licensing, bundled asset rights, hosted access controls, and GitHub protection settings require owner review before public access. Review [the public access checklist](docs/PUBLIC_ACCESS_REVIEW.md) before changing repository visibility.
