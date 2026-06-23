import 'package:flutter_test/flutter_test.dart';
import 'package:partscan/app.dart';

void main() {
  testWidgets('App starts without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PartScanApp(
      initialLocale: 'en',
      initialDarkMode: true,
    ));

    // Verify the app starts successfully.
    expect(find.byType(PartScanApp), findsOneWidget);
  });
}
