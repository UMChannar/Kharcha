import 'package:kharcha/data/import/xlsx_cell.dart';

class XlsxSheet {
  const XlsxSheet({required this.name, required this.rows});

  final String name;

  /// 1-based row number, then 0-based column index.
  final Map<int, Map<int, XlsxCell>> rows;

  XlsxCell? cell(int row, int col) => rows[row]?[col];

  String? text(int row, int col) => cell(row, col)?.displayText;

  int get maxRow => rows.keys.fold(0, (a, b) => a > b ? a : b);

  ({int row, int col})? find(
    bool Function(String text) test, {
    int fromRow = 1,
    int? toRow,
    int? col,
  }) {
    final last = toRow ?? maxRow;
    for (var r = fromRow; r <= last; r++) {
      final cells = rows[r];
      if (cells == null) {
        continue;
      }
      final cols = cells.keys.toList()..sort();
      for (final c in cols) {
        if (col != null && c != col) {
          continue;
        }
        final value = cells[c]!.displayText;
        if (value != null && value.isNotEmpty && test(value)) {
          return (row: r, col: c);
        }
      }
    }
    return null;
  }
}
