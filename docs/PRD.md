# Product Requirements Document (PRD) & Product Roadmap
**Project Name:** SafeAllergy (حساسية آمنة)  
**Author:** Product Management & Engineering  
**Version:** 1.0.0 (Current App Version: v0.1.0)  
**Date:** May 22, 2026  
**Status:** Approved / In Development  
**Target Platform:** Mobile (iOS & Android - Flutter)  
**Target Market:** Egypt  

---

## 1. Executive Summary
SafeAllergy (حساسية آمنة) is a mobile application built using Flutter designed to alleviate food allergy anxiety for users in Egypt. The application provides an intuitive toolset to manage dietary restrictions, verify manufactured food safety through instant barcode scanning, and locate restaurants and stores that cater to specific food allergies safely.

By combining a localized product database (featuring local Egyptian brands), global food database integration (via OpenFoodFacts), and a verified directory of local food establishments, SafeAllergy acts as a personal health companion. It ensures that individuals suffering from allergies (e.g., Gluten, Dairy, Peanuts) can make informed, safe, and confident food choices.

---

## 2. Product Objectives & Value Proposition
*   **Empowerment:** Shift food safety decision-making from stressful guesswork to instant, database-backed verification.
*   **Localization First:** Specifically address the Egyptian consumer market by pre-populating popular local brands (e.g., Juhayna, Abu Auf, Lino, Imtenan) and local restaurants.
*   **Real-time Analysis:** Utilize barcode scanning to instantly alert users to hidden allergens in packaged goods.
*   **Dining Security:** Document specific restaurant menus and filter menu items dynamically based on the user's specific allergy profile.
*   **Accessibility:** Provide complete Arabic (RTL) and English localization to ensure usability across all demographics in Egypt.

---

## 3. Current Version (v0.1.0) Feature Specifications

The following features represent the core functionality implemented in the current version of the application:

### 3.1. User Onboarding & Initialization
*   **Feature Description:** A clean, visually engaging 3-step onboarding flow that explains the app's core utilities:
    1.  **Eat with Confidence:** Explanation of personalized safe-menu browsing.
    2.  **Scan and Verify:** Guide on barcode verification.
    3.  **Find Safe Places:** Introduction to safe restaurant finder.
*   **User Action:** Swipe navigation through slides, with options to "Skip" or click "Next" transitioning into the setup page.
*   **Technical Details:** State is tracked locally via `shared_preferences` (`hasSeenOnboarding` boolean flag).

### 3.2. Secure Authentication
*   **Feature Description:** In-app user authentication offering two access paths: guest access and registered account access.
*   **Functional Components:**
    *   Sign Up with Full Name, Email, and Password.
    *   Sign In with Email and Password.
    *   Social Authentication buttons (Google & Apple) for quick sign-in.
    *   Profile Settings management including profile picture updates (uploaded to Firebase Storage).
    *   Secure Account deletion and logout options.
*   **Technical Details:** Integrated via `firebase_auth` for user accounts, `cloud_firestore` for user metadata, and `firebase_storage` for profile picture uploads.

### 3.3. Personalized Allergy Profile Setup
*   **Feature Description:** During initialization (or from profile settings), users select their specific allergens.
*   **Supported Allergens in v0.1.0:**
    *   🥛 **Dairy** (Milk, butter, cheese, cream, yogurt, lactose)
    *   🥜 **Peanuts** (Peanuts, peanut butter, peanut oil)
    *   🌾 **Gluten** (Gluten, wheat, barley, rye, oats)
    *   🦐 **Shellfish** (Crustaceans, molluscs, shrimp, prawns, crab, lobster)
    *   🥚 **Eggs** (Eggs, egg derivatives)
    *   🌱 **Soy** (Soya, soybeans, soy lecithin)
    *   🌰 **Tree Nuts** (Hazelnuts, almonds, walnuts, cashews, pistachios)
    *   ❓ **Other** (Free-text additions)
*   **Technical Details:** Allergies are stored as a `StringList` in local preferences (`selectedAllergies`) and dynamically compared with ingredients in real-time.

### 3.4. Dynamic Home Dashboard
*   **Feature Description:** The main landing screen featuring a dashboard of personalized widgets.
*   **Functional Components:**
    *   **Personalized Header:** Dynamic greeting displaying user's name or "Welcome Guest" with profile picture.
    *   **Allergy Profile Section:** Displays current active allergens as chips, with a quick "Edit" button.
    *   **Scan Now Card:** Prominent CTA prompting users to open the barcode scanner.
    *   **Recommended Stores:** Horizontal list of nearby safe-dining stores matching the user's profile.
    *   **Educational Resources (Latest Tips):** Dynamic feed of articles and advice regarding allergy management.
*   **Technical Details:** Implemented with `HomeContent` widget, utilizing a BLoC-driven approach to load resources and profile state.

### 3.5. Live Barcode Scanner & Safety Check
*   **Feature Description:** Real-time camera scanner that reads product barcodes and processes ingredients.
*   **Functional Components:**
    *   **Live Camera Overlay:** Styled camera view with a green scanning animation bar and corner markers.
    *   **Flashlight/Torch Toggle:** Floating control to turn the device camera flash on/off in low lighting.
    *   **Instant Safety Assessment Panel (Bottom Sheet):** Shows one of two states:
        *   🟢 **Safe For You:** If the product contains no allergens matching the user's profile.
        *   🔴 **Not Safe For You:** Displays clear warnings mapping exactly which ingredient triggered the alert (e.g., "Contains Gluten").
    *   **Nutritional Summary:** Quick view of Calories, Sugar, and Fats (per 100g).
    *   **Product Action CTAs:** Bookmarking/Saving button and a "View full ingredient list" button.
*   **Technical Details:** Uses `mobile_scanner` for barcode reading. Resolves details via `openfoodfacts` API and falls back to a seeded offline database (`ProductSeeder`) populated with common Egyptian items.

### 3.6. Safe Places Finder (Store Directory)
*   **Feature Description:** Directory containing verified restaurants, bakeries, and grocery stores.
*   **Functional Components:**
    *   **Stores Tab:** Lists shops like "Chef Hamdy Gluten Free", "KAJU", and "Healthy & Tasty".
    *   **Products Tab:** Quick list of local verified safe products.
    *   **Store Detail Page:** Displays storefront image, user rating, "Open Now" status, contact phone, branch locations, social links, and the specific menu.
    *   **Dynamic Menu Filtering:** The store's menu items automatically mark themselves as "Safe" or "Unsafe" depending on the user's selected allergies.
    *   **Navigation Actions:** One-click redirection to Google Maps for branch locations.
*   **Technical Details:** Integrated via Firestore queries, fetching collection `stores` and subcollection `menuItems` in real-time.

### 3.7. Bookmarking & Local Saved List
*   **Feature Description:** Dedicated screen allowing users to bookmark safe products and stores.
*   **Functional Components:**
    *   **Saved Stores tab:** Quick access to saved dining locations.
    *   **Saved Products tab:** Quick access to verified safe products.
    *   **Bookmark Toggle:** Integrated into product details, store details, and scanning panels.
*   **Technical Details:** Managed via `SavedService` using local storage (`shared_preferences`) as `saved_stores` and `saved_products` JSON arrays.

### 3.8. In-App Legal & Localization
*   **Feature Description:** Complete localization and legal compliancy framework.
*   **Functional Components:**
    *   **Terms & Privacy Pages:** Dedicated native UI pages for Privacy Policy and Terms of Service.
    *   **Dual Language Support:** Full translation tables for English and Arabic.
*   **Technical Details:** Multi-language handled via Flutter's `intl` and `app_localizations`. App currently forces Arabic (`locale: Locale('ar')`) for demographic demonstration but supports switching.

---

## 4. Product Technical Workflows

### 4.1. Barcode Scanning & Safety Analysis Flow

```
[ User Presses Scan ] 
        │
        ▼
[ Open Camera (mobile_scanner) ] ────► [ Read Barcode Value ]
                                               │
                                               ▼
                                   [ Query OpenFoodFacts API ]
                                       & local product cache
                                               │
                                               ▼
                                   [ Parse Allergen Tags ]
                                               │
                                               ▼
                                   [ Retrieve User Allergies ]
                                       (shared_preferences)
                                               │
                                               ▼
                                    Are any parsed allergens 
                                    in user allergy profile?
                                        /            \
                                      YES             NO
                                      /                \
                                    ▼                    ▼
                           [ Not Safe Alert ]       [ Safe Alert ]
                           Show specific warning   Show green check
```

### 4.2. In-App Data Architecture
*   **Firestore Database Collections:**
    *   `users`: Documents mapped by Firebase User ID, storing profile metadata and profile photo URLs.
    *   `stores`: Documents storing restaurant names, overall ratings, descriptions, contact info, coordinates, and images.
        *   `menuItems` (Subcollection): Store menus with detailed ingredients and allergy tags.
    *   `products`: Cache of localized packaged foods with barcodes, brands, categories, organic status, and allergen flags.
    *   `resources`: Educational articles, titles, body content, and cover image references.

---

## 5. Future Features & Product Roadmap

To grow SafeAllergy into Egypt's leading food safety platform, development will proceed in structured phases:

```
┌────────────────────────────────────────────────────────┐
│  PHASE 1: Core Expansion & Crowdsourcing Database     │ (Months 1-3)
└───────────────────────────┬────────────────────────────┘
                            ▼
┌────────────────────────────────────────────────────────┐
│  PHASE 2: Location-Based Features & Proximity Alerts   │ (Months 3-6)
└───────────────────────────┬────────────────────────────┘
                            ▼
┌────────────────────────────────────────────────────────┐
│  PHASE 3: Social, Community Reviews & Warning Reports  │ (Months 6-9)
└───────────────────────────┬────────────────────────────┘
                            ▼
┌────────────────────────────────────────────────────────┐
│  PHASE 4: OCR Ingredient Scanner & AI Analysis         │ (Months 9-12)
└───────────────────────────┬────────────────────────────┘
                            ▼
┌────────────────────────────────────────────────────────┐
│  PHASE 5: Business Portal & Partner Store Dashboard    │ (Month 12+)
└────────────────────────────────────────────────────────┘
```

### Phase 1: Database Expansion & Crowdsourcing (Months 1–3)
*   **User Product Submissions:** Allow users to submit new products. If a scanned barcode is not found in OpenFoodFacts or the local database, users can snap pictures of the ingredient label and submit the product details.
*   **Community Verification Loop:** Allow trusted community members/moderators to verify user submissions before publishing them to the public Firestore database.
*   **Expanded Local Brand Partnerships:** Active onboarding of local Egyptian manufacturers to directly upload product ingredient sheets.

### Phase 2: Location-Based Services (Months 3–6)
*   **Interactive Map View:** Integrate Google Maps within the "Safe Places Finder" to display nearby safe restaurants as map pins.
*   **Proximity Alerts (Geofencing):** Trigger push notifications when a user is within 100 meters of a verified "Gluten-Free" or "Dairy-Free" restaurant branch.
*   **Distance Filtering:** Sort restaurants based on real-time GPS distance.

### Phase 3: Social Integration & Safety Reports (Months 6–9)
*   **Allergy Reviews & Ratings:** Allow users to comment on store detail pages specifically discussing the store's safety measures (e.g., "Very helpful staff, verified clean utensils for wheat allergy").
*   **In-App Reporting (Report Incorrect Item):** If an ingredient changes, users can flag items. If a product gets 3 reports, it is automatically marked "Under Review" and hidden from guest searches.
*   **Sharing Functionality:** Enable sharing safe recipes, products, or restaurant recommendations directly to WhatsApp and social media.

### Phase 4: AI Ingredient Scanner (Months 9–12)
*   **OCR Image Text Recognition:** Implement on-device Text Recognition (via ML Kit) to scan printed ingredient text on packages. This is crucial for local Egyptian products that lack registered barcodes.
*   **Gemini API AI Ingredient Auditor:** Send recognized ingredients to a lightweight AI model to check for complex scientific names of allergens (e.g., recognizing "whey" or "casein" as dairy, or "spelt" as gluten).

### Phase 5: Business Integration & Monetization (Month 12+)
*   **Restaurant Dashboard:** A dedicated web portal for Egyptian restaurants to manage their menus, upload certifications, and pay for featured listing spots on the SafeAllergy home page.
*   **Certified Safe Badges:** Partner with health organizations in Egypt to award official "SafeAllergy Certified" physical window stickers to top-rated restaurants.
*   **Premium Dietary Plans:** Paid subscription offering specialized diet plans (e.g., low-histamine, FODMAP) in addition to basic allergen checking.

---

## 6. Non-Functional & Technical Requirements

### 6.1. Security and Privacy
*   **Health Data Privacy:** Since allergy lists constitute personal health information (PHI), these preferences must be kept secure. Users should be able to run the app anonymously without storing health profiles on public servers (Guest Mode stores data strictly inside local `shared_preferences`).
*   **Database Security Rules:** Firestore security rules must restrict read/write access:
    *   `users` profile directories read/writeable only by the authenticated owner.
    *   `stores`, `products`, and `resources` directories readable by all users, but writeable only by admin SDK instances.

### 6.2. Performance
*   **Camera Initialization:** Mobile scanner view must initialize in less than 500ms.
*   **Lookup Latency:** Barcode queries using OpenFoodFacts API should fall back to local database lookups if the API fails or takes longer than 2.0 seconds.
*   **Offline Support:** Basic safety check functionality must work offline for cached and seeded products.

### 6.3. User Interface & Accessibility (a11y)
*   **Localization (RTL/LTR Support):** UI templates must support fluid layout mirroring when switching between Arabic and English.
*   **Font Scaling:** App text styling must scale appropriately with OS system accessibility font sizes.
*   **Contrast Ratios:** Maintain a minimum 4.5:1 color contrast ratio for all textual elements against the application's pale green/white backgrounds.

---

## 7. Appendix: Google Docs Compatibility Guidelines
This document was structured specifically to ensure clean compatibility when copying or importing it into Google Docs. 

To load this into Google Docs:
1.  **Direct Copy-Paste:** Copy the text in this file and paste it directly into an active Google Doc. Google Docs automatically parses Markdown formatting (like headers, bolding, lists, and horizontal dividers) upon paste.
2.  **File Import:** Save this file with a `.txt` or `.md` extension. In Google Drive, choose *File upload*, right-click the uploaded file, and select *Open with -> Google Docs*. Google Docs will convert the document structure cleanly.
3.  **Bolding and Lists:** All nested features use standard bullet lists (`*` and `-`) which map directly to Google Docs bullet points.
