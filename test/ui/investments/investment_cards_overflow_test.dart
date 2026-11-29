import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/domain/models/performance_month_row.dart';
import 'package:kharcha/domain/models/year_end_summary.dart';
import 'package:kharcha/ui/investments/widgets/performance_month_card.dart';
import 'package:kharcha/ui/investments/widgets/year_end_summary_card.dart';
import 'package:kharcha/ui/theme/app_theme.dart';

void main() {
  Future<void> pumpAt(WidgetTester tester, double width, Widget child) async {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );
  }

  for (final width in [320.0, 375.0]) {
    testWidgets('performance card fits large amounts at $width px', (
      tester,
    ) async {
      await pumpAt(
        tester,
        width,
        const PerformanceMonthCard(
          row: PerformanceMonthRow(
            month: YearMonth(2026, 6),
            sipAddedPaisa: 1234567800,
            totalInvestedPaisa: 1234567800,
            valuePaisa: 1234567800,
            profitLossPaisa: 1234567800,
            returnFraction: -0.0707,
            dividendsPaisa: 1234567800,
          ),
          editable: false,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('+Rs 1,23,45,678'), findsOneWidget);
      expect(find.text('Rs 1,23,45,678'), findsNWidgets(4));
    });

    testWidgets('year-end card fits large amounts at $width px', (
      tester,
    ) async {
      await pumpAt(
        tester,
        width,
        const YearEndSummaryCard(
          summary: YearEndSummary(
            sipTotalPaisa: 1234567800,
            totalInvestedPaisa: 1234567800,
            decProfitLossPaisa: -866500,
            decReturnFraction: -0.0707,
            dividendsPaisa: 1234567800,
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('-Rs 8,665'), findsOneWidget);
      expect(find.text('Rs 1,23,45,678'), findsNWidgets(3));
    });
  }
}
