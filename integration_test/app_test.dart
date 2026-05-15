import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safe_allergy/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Take marketing screenshots', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    // 1. Scan Screen
    // You might need to add specific taps to navigate to the exact state you want to screenshot
    await binding.takeScreenshot('scan');

    // 2. Discover Screen
    // Example: tapping the bottom navigation bar item for Discover
    // await tester.tap(find.text('Discover').or(find.byIcon(Icons.map)));
    // await tester.pumpAndSettle();
    // await binding.takeScreenshot('discover');

    // 3. Profile Screen
    // Example: tapping the profile icon
    // await tester.tap(find.text('Profile').or(find.byIcon(Icons.person)));
    // await tester.pumpAndSettle();
    // await binding.takeScreenshot('profile');
    
    // Note: Adjust the `find.text` or `find.byIcon` based on your actual UI components!
  });
}
