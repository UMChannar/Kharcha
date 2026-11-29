import 'package:flutter/material.dart';
import 'package:kharcha/core/money/money_formatter.dart';
import 'package:kharcha/ui/common/money_grid_row.dart';
import 'package:kharcha/ui/theme/app_spacing.dart';
import 'package:kharcha/ui/theme/app_text_styles.dart';

/// Horizontally scrollable table: a label column followed by money columns.
class MoneyGrid extends StatelessWidget {
  const MoneyGrid({
    super.key,
    required this.columns,
    required this.rows,
    this.totalsRow,
  });

  /// Header texts: the label column first, then one per money column.
  final List<String> columns;
  final List<MoneyGridRow> rows;
  final MoneyGridRow? totalsRow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cellStyle = AppTextStyles.money(textTheme);
    final totalStyle = cellStyle.copyWith(fontWeight: FontWeight.w800);

    DataRow buildRow(MoneyGridRow row, TextStyle style) {
      return DataRow(
        cells: [
          DataCell(Text(row.label, style: style)),
          for (final paisa in row.paisa)
            DataCell(
              Align(
                alignment: Alignment.centerRight,
                child: Text(_format(paisa), style: style),
              ),
            ),
        ],
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: AppSpacing.xl,
        columns: [
          for (var i = 0; i < columns.length; i++)
            DataColumn(label: Text(columns[i]), numeric: i > 0),
        ],
        rows: [
          for (final row in rows) buildRow(row, cellStyle),
          if (totalsRow != null) buildRow(totalsRow!, totalStyle),
        ],
      ),
    );
  }

  String _format(int paisa) {
    if (paisa == 0) {
      return '–';
    }
    return MoneyFormatter.format(paisa).replaceFirst('Rs ', '');
  }
}
