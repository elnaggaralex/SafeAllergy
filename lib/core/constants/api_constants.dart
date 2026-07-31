class ApiConstants {
  static const String googlePollenBaseUrl = 'https://pollen.googleapis.com/v1';
  
  // Google Pollen API Key placeholder (can be overridden via environment or build config)
  static const String googlePollenApiKey = String.fromEnvironment(
    'GOOGLE_POLLEN_API_KEY',
    defaultValue: 'AIzaSy_MOCK_GOOGLE_POLLEN_API_KEY',
  );

  // Default fallback location coordinates (Cairo, Egypt)
  static const double defaultLatitude = 29.9765;
  static const double defaultLongitude = 31.1313;
}
