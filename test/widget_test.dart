import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:force_calculator/main.dart';

void main() {
  DateTime fixedNow() => DateTime(2026, 2, 17, 8, 16);

  testWidgets('performs basic addition in normal mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ForceCalculatorApp());

    await tester.tap(find.byKey(const Key('btn_1')));
    await tester.tap(find.byKey(const Key('btn_+')));
    await tester.tap(find.byKey(const Key('btn_2')));
    await tester.tap(find.byKey(const Key('btn_=')));
    await tester.pump();

    final display = tester.widget<Text>(find.byKey(const Key('display')));
    expect(display.data, '3');
  });

  testWidgets('long press plus enters force and hijacks all taps', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(ForceCalculatorApp(nowProvider: fixedNow));

    await tester.tap(find.byKey(const Key('btn_1')));
    await tester.longPress(find.byKey(const Key('btn_+')));
    await tester.pump();

    await tester.tap(find.byKey(const Key('btn_-')));
    await tester.pump();
    final displayAfterFirstTap = tester.widget<Text>(
      find.byKey(const Key('display')),
    );
    expect(displayAfterFirstTap.data, '2');

    await tester.tap(find.byKey(const Key('btn_=')));
    await tester.pump();
    final displayAfterSecondTap = tester.widget<Text>(
      find.byKey(const Key('display')),
    );
    expect(displayAfterSecondTap.data, '20');
  });

  testWidgets(
    'long press plus does not enter force when current exceeds secret',
    (WidgetTester tester) async {
      await tester.pumpWidget(ForceCalculatorApp(nowProvider: fixedNow));

      const large = '300000000000';
      for (final digit in large.split('')) {
        await tester.tap(find.byKey(Key('btn_$digit')));
      }

      await tester.longPress(find.byKey(const Key('btn_+')));
      await tester.pump();

      await tester.tap(find.byKey(const Key('btn_7')));
      await tester.pump();

      final display = tester.widget<Text>(find.byKey(const Key('display')));
      expect(display.data, '7');
    },
  );
}
