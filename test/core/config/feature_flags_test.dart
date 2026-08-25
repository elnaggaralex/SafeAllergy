import 'package:flutter_test/flutter_test.dart';
import 'package:safe_allergy/core/config/feature_flags.dart';

void main() {
  group('FeatureFlags', () {
    test('enableEnvironmentalAllergies defaults to false', () {
      expect(FeatureFlags.enableEnvironmentalAllergies, isFalse);
    });
  });
}
