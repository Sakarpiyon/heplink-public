import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:heplink/app/app.dart';
import 'package:heplink/shared/utils/liquid_config.dart';

void main() {
  setUp(() {
    LiquidConfig.enableGlass = false;
  });

  testWidgets('loads onboarding hero text', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HeplinkApp()));
    await tester.pumpAndSettle();

    expect(find.textContaining('Link'), findsWidgets);
  });
}
