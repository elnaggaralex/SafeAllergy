# SafeAllergy

SafeAllergy is a mobile application built with Flutter that helps users manage their dietary restrictions and verify food safety by tracking their allergies and scanning products.

## Features

- **Interactive Onboarding:** Guides users through the core benefits of the application.
- **Allergy Management:** Let users easily select, add, edit, and keep track of their personal food allergies (e.g. Dairy, Peanuts, Gluten, Shellfish).
- **Product Scanning:** Barcode scanning functionality for assessing real-time food safety.
- **Secure Authentication:** User sign-up and login workflows connected through Firebase Authentication.
- **Multi-Language Support:** Fully localized with both English and Arabic language options built-in.
- **Responsive State & Local Storage:** Seamlessly stores and loads user preferences directly on the device using `shared_preferences`.

## Project Setup

### Prerequisites

You need the following installed:
- [Flutter SDK](https://flutter.dev/docs/get-started/install) 
- [Dart](https://dart.dev/get-dart)
- An IDE such as VS Code or Android Studio
- If you're building for iOS, verify you have [CocoaPods](https://guides.cocoapods.org/using/getting-started.html) installed.

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/elnaggaralex/SafeAllergy.git
   cd SafeAllergy
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Install iOS Pods (macOS only):**
   ```bash
   cd ios
   pod install --repo-update
   cd ..
   ```

4. **Launch the application:**
   ```bash
   flutter run
   ```

## Technology Stack

- **Frontend Framework:** Flutter & Dart
- **Backend & Cloud Services:** Firebase (Authentication, Core), OpenFoodFacts API
- **Local Storage:** SharedPreferences
