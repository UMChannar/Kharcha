import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/ui/common/month_switcher.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    required YearMonth value,
    YearMonth? min,
    required ValueChanged<YearMonth> onChanged,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MonthSwitcher(value: value, min: min, onChanged: onChanged),
        ),
      ),
    );
  }

  IconButton previous(WidgetTester tester) => tester.widget<IconButton>(
    find.widgetWithIcon(IconButton, Icons.chevron_left),
  );

  testWidgets('previous is disabled at min', (tester) async {
    await pump(
      tester,
      value: const YearMonth(2025, 11),
      min: const YearMonth(2025, 11),
      onChanged: (_) {},
    );
    expect(previous(tester).onPressed, isNull);
  });

  testWidgets('previous works above min and without min', (tester) async {
    YearMonth? picked;
    await pump(
      tester,
      value: const YearMonth(2025, 12),
      min: const YearMonth(2025, 11),
      onChanged: (m) => picked = m,
    );
    await tester.tap(find.byIcon(Icons.chevron_left));
    expect(picked, const YearMonth(2025, 11));

    await pump(tester, value: const YearMonth(2025, 11), onChanged: (_) {});
    expect(previous(tester).onPressed, isNotNull);
  });
}
