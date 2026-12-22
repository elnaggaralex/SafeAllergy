.PHONY: setup build release test clean help screenshots

# Colors for output
BLUE = \033[0;34m
NC = \033[0m # No Color

help:
	@echo "$(BLUE)SafeAllergy Makefile$(NC)"
	@echo "Usage:"
	@echo "  make setup        - Install dependencies (Flutter & CocoaPods)"
	@echo "  make build        - Build the iOS IPA"
	@echo "  make release      - Build and upload the IPA to TestFlight"
	@echo "  make test         - Run unit tests"
	@echo "  make screenshots  - Generate screenshots using integration tests"
	@echo "  make clean        - Clean build artifacts"

setup:
	@echo "$(BLUE)Installing dependencies...$(NC)"
	flutter pub get
	cd ios && pod install

build: build-android build-ios

build-android:
	@echo "$(BLUE)Building Android App Bundle (AAB)...$(NC)"
	flutter build appbundle --release

build-apk:
	@echo "$(BLUE)Building Android APK...$(NC)"
	flutter build apk --release

build-ios:
	@echo "$(BLUE)Building iOS IPA...$(NC)"
	flutter build ipa --release --export-options-plist=ios/ExportOptions.plist

release:
	@echo "$(BLUE)Starting automated build and release to TestFlight...$(NC)"
	cd ios && bundle exec fastlane beta

test:
	@echo "$(BLUE)Running unit tests...$(NC)"
	flutter test

screenshots:
	@echo "$(BLUE)Generating screenshots...$(NC)"
	flutter test integration_test/app_test.dart
	cd ios && bundle exec fastlane screenshots

clean:
	@echo "$(BLUE)Cleaning project...$(NC)"
	flutter clean
	rm -rf build/
