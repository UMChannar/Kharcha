import 'dart:typed_data';

import 'xlsx_fixture_builder.dart';

const _names = [
  'PSX — Alpha ETF',
  'Beta Pension PF',
  'GAMA',
  'DLTA',
  'EPSN',
  'ZETA',
  'THTA',
];

const _monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const _short = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

// Rupees by fund index, then month (1-based).
const _sip2026 = <int, Map<int, int>>{
  0: {6: 5000, 7: 5000, 8: 5500, 9: 5500},
  1: {6: 6000, 7: 4000, 8: 10000, 9: 8000},
  2: {6: 7000, 7: 2500},
  3: {7: 3000, 8: 4000},
  4: {7: 2000, 9: 5000},
  5: {7: 2500, 8: 3500},
  6: {7: 3000, 9: 4500},
};

const _dividends2026 = <int, Map<int, int>>{
  0: {7: 150},
  2: {8: 120, 11: 120},
  3: {8: 100, 11: 140},
  4: {11: 90},
  5: {10: 80, 11: 80},
  6: {10: 60},
};

const _valuations2026 = <int, int>{
  6: 18900,
  7: 38800,
  8: 64500,
  9: 84200,
  10: 88000,
};

String _col(int index) => String.fromCharCode(65 + index);

void _tracker(
  XlsxSheetBuilder s, {
  required int year,
  required bool first,
  required bool dividendNamesCached,
  required int initialAlpha,
}) {
  s.text('A17', 'MONTHLY SIP TRACKER — $year');
  s.text('A18', 'Fund Name');
  s.text('B18', 'Initial Inv. (Rs)');
  for (var m = 0; m < 12; m++) {
    s.text('${_col(2 + m)}18', _short[m]);
  }
  s.text('O18', 'Total Invested (Rs)');
  for (var i = 0; i < _names.length; i++) {
    final row = 19 + i;
    s.text('A$row', _names[i]);
    if (first) {
      s.number('B$row', i == 0 ? initialAlpha : 0);
    } else {
      s.formulaNumber('B$row', "'${year - 1}'!O$row", 0);
    }
    for (var m = 1; m <= 12; m++) {
      s.number('${_col(1 + m)}$row', first ? (_sip2026[i]?[m] ?? 0) : 0);
    }
    s.formulaNumber('O$row', 'SUM(B$row:N$row)', 0);
  }
  s.text('A26', 'TOTAL');
  s.formulaNumber('O26', 'SUM(O19:O25)', 0);

  s.text('A28', 'MONTHLY PERFORMANCE TRACKER — $year');
  const headers = [
    'Month',
    'SIP Added (Rs)',
    'Total Invested (Rs)',
    'Portfolio Value (Rs)',
    'Profit / Loss (Rs)',
    'Return (%)',
    'Dividends (Rs)',
  ];
  for (var c = 0; c < headers.length; c++) {
    s.text('${_col(c)}29', headers[c]);
  }
  for (var m = 1; m <= 12; m++) {
    final row = 29 + m;
    s.text('A$row', _monthNames[m - 1]);
    s.formulaNumber('B$row', 'SUM(${_col(1 + m)}19:${_col(1 + m)}25)', 0);
    s.formulaNumber('C$row', 'SUM(B30:B$row)', 0);
    final value = first ? _valuations2026[m] : null;
    if (value != null) {
      s.number('D$row', value);
    }
    s.formulaNumber('E$row', 'D$row-C$row', 0);
    s.formulaNumber('F$row', 'IFERROR(E$row/C$row,0)', 0);
    s.formulaNumber('G$row', '${_col(1 + m)}55', 0);
  }

  s.text('A46', 'MONTHLY DIVIDEND TRACKER — $year (Net, Rs)');
  s.text('A47', 'Fund Name');
  s.text('B47', 'Prior Years (Rs)');
  for (var m = 0; m < 12; m++) {
    s.text('${_col(2 + m)}47', _short[m]);
  }
  s.text('O47', 'Total Received (Rs)');
  for (var i = 0; i < _names.length; i++) {
    final row = 48 + i;
    s.formulaText(
      'A$row',
      '=A${19 + i}',
      dividendNamesCached ? _names[i] : null,
    );
    if (first) {
      s.number('B$row', 0);
    } else {
      s.formulaNumber('B$row', "'${year - 1}'!O$row", 0);
    }
    for (var m = 1; m <= 12; m++) {
      s.number('${_col(1 + m)}$row', first ? (_dividends2026[i]?[m] ?? 0) : 0);
    }
    s.formulaNumber('O$row', 'SUM(B$row:N$row)', 0);
  }
  s.text('A55', 'TOTAL');
  s.formulaNumber('O55', 'SUM(O48:O54)', 0);
}

/// The verified 2026 layout of the user's spreadsheet, rebuilt in code, plus a
/// "2027" sheet that only has carry-over formulas.
Uint8List buildPortfolio2026Workbook({
  bool dividendNamesCached = true,
  int initialAlpha = 0,
}) {
  final book = XlsxFixtureBuilder();
  final s = book.addSheet('2026');
  s.text('A4', '#');
  s.text('B4', 'Investment Name');
  s.text('C4', 'Category');
  s.text('D4', 'Amount Invested (Rs)');
  s.text('E4', '% of Portfolio');
  s.text('F4', 'Notes');
  const categories = [
    'ETF',
    'Pension Fund',
    'Stock',
    'Stock',
    'Stock',
    'Stock',
    'Stock',
  ];
  const summaryNames = [
    'PSX — Alpha ETF',
    'Beta Pension Fund',
    'GAMA',
    'DLTA',
    'EPSN',
    'ZETA',
    'THTA',
  ];
  for (var i = 0; i < 7; i++) {
    final row = 5 + i;
    s.number('A$row', i + 1);
    if (i < 2) {
      s.text('B$row', summaryNames[i]);
    } else {
      s.formulaText('B$row', '=A${19 + i}', summaryNames[i]);
    }
    s.text('C$row', categories[i]);
    s.formulaNumber('D$row', 'O${19 + i}', 0);
  }
  s.text('B12', 'TOTAL');
  _tracker(
    s,
    year: 2026,
    first: true,
    dividendNamesCached: dividendNamesCached,
    initialAlpha: initialAlpha,
  );

  final next = book.addSheet('2027');
  _tracker(
    next,
    year: 2027,
    first: false,
    dividendNamesCached: dividendNamesCached,
    initialAlpha: 0,
  );
  return book.build();
}
