import 'package:shared_preferences/shared_preferences.dart';

abstract class PreferencesLocalDataSource {
  bool getHasSeenOnboarding();
  Future<void> setHasSeenOnboarding(bool value);
  bool getHasCompletedSetup();
  Future<void> setHasCompletedSetup(bool value);
  List<String> getSelectedAllergies();
  Future<void> setSelectedAllergies(List<String> allergies);
}

class PreferencesLocalDataSourceImpl implements PreferencesLocalDataSource {
  final SharedPreferences sharedPreferences;

  PreferencesLocalDataSourceImpl({required this.sharedPreferences});

  @override
  bool getHasSeenOnboarding() => sharedPreferences.getBool('hasSeenOnboarding') ?? false;

  @override
  Future<void> setHasSeenOnboarding(bool value) => sharedPreferences.setBool('hasSeenOnboarding', value);

  @override
  bool getHasCompletedSetup() => sharedPreferences.getBool('hasCompletedSetup') ?? false;

  @override
  Future<void> setHasCompletedSetup(bool value) => sharedPreferences.setBool('hasCompletedSetup', value);

  @override
  List<String> getSelectedAllergies() => sharedPreferences.getStringList('selectedAllergies') ?? [];

  @override
  Future<void> setSelectedAllergies(List<String> allergies) => sharedPreferences.setStringList('selectedAllergies', allergies);
}
