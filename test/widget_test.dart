import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:g_noise/app/app.dart';

void main() {
  testWidgets('App starts without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: GNoiseApp(),
      ),
    );

    // Verify app title is shown
    expect(find.text('G-Noise'), findsOneWidget);
  });
}
