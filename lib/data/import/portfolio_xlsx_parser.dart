import 'dart:isolate';
import 'dart:typed_data';

import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/errors/user_message.dart';
import 'package:kharcha/core/logging/debug_log.dart';
import 'package:kharcha/core/money/money_parser.dart';
import 'package:kharcha/core/text/name_rules.dart';
import 'package:kharcha/core/time/year_month.dart';
import 'package:kharcha/data/import/xlsx_cell.dart';
import 'package:kharcha/data/import/xlsx_reader.dart';
import 'package:kharcha/data/import/xlsx_sheet.dart';
import 'package:kharcha/domain/models/holding_category.dart';
import 'package:kharcha/domain/models/parsed_amount.dart';
import 'package:kharcha/domain/models/parsed_holding.dart';
import 'package:kharcha/domain/models/parsed_portfolio.dart';

/// Turns the investment spreadsheet into plain data. Blocks are found by their
/// header text, and only numbers typed in by hand (not formulas) are read.
/// Pure Dart so it can run in a background isolate.
class PortfolioXlsxParser {
  const PortfolioXlsxParser._();

  static final RegExp _yearSheet = RegExp(r'^\d{4}$');
  static const List<String> _months = [
    'jan',
    'feb',
    'mar',
    'apr',
    'may',
    'jun',
    'jul',
    'aug',
    'sep',
    'oct',
    'nov',
    'dec',
  ];
  static const List<String> _monthNames = [
    'january',
    'february',
    'march',
    'april',
    'may',
    'june',
    'july',
    'august',
    'september',
    'october',
    'november',
    'december',
  ];
  static const int _maxRows = 200;
  static const int _maxNameLength = 60;

  static ParsedPortfolio parse(Uint8List bytes) {
    try {
      return _parse(bytes);
    } on AppException catch (e) {
      return ParsedPortfolio(errors: [e.message]);
    } catch (e) {
      debugLog('Portfolio parse failed: ${e.runtimeType}');
      return const ParsedPortfolio(errors: [genericErrorMessage]);
    }
  }

  static Future<ParsedPortfolio> parseInBackground(Uint8List bytes) =>
      Isolate.run(() => parse(bytes));

  static String _norm(String text) => text.trim().toLowerCase();

  static String _key(String text) => NameRules.looseKey(text);

  static int? _monthIndex(String header) {
    final text = _norm(header);
    if (text == 'sept') {
      return 9;
    }
    final short = _months.indexOf(text);
    if (short >= 0) {
      return short + 1;
    }
    final full = _monthNames.indexOf(text);
    return full < 0 ? null : full + 1;
  }

  static bool _isTotal(String? text) =>
      text != null && _norm(text).startsWith('total');

  static HoldingCategory _category(String text) {
    final key = _key(text);
    if (key == 'etf') {
      return HoldingCategory.etf;
    }
    if (key.contains('pension')) {
      return HoldingCategory.pensionFund;
    }
    if (key.contains('stock') || key.contains('share')) {
      return HoldingCategory.stock;
    }
    if (key.contains('mutual')) {
      return HoldingCategory.mutualFund;
    }
    return HoldingCategory.other;
  }

  static ParsedPortfolio _parse(Uint8List bytes) {
    final workbook = XlsxReader.read(
      bytes,
      includeSheet: (name) => _yearSheet.hasMatch(name),
    );
    final sheets = [...workbook.sheets]
      ..sort((a, b) => int.parse(a.name).compareTo(int.parse(b.name)));
    if (sheets.isEmpty) {
      return const ParsedPortfolio(
        errors: [
          "This doesn't look like the investment spreadsheet "
              "(no year sheets like '2026').",
        ],
      );
    }

    final warnings = <String>[];
    final names = <String, String>{};
    final order = <String>[];
    String canonical(String name) {
      final key = _key(name);
      return names.putIfAbsent(key, () {
        order.add(key);
        return name.trim();
      });
    }

    final contributions = <ParsedAmount>[];
    final dividends = <ParsedAmount>[];
    final valuations = <YearMonth, int>{};
    final sipNamesBySheet = <String, List<String>>{};
    var foundAnyTracker = false;
    final earliest = sheets.first;
    final earliestSipKeys = <String>[];

    for (final sheet in sheets) {
      final year = int.parse(sheet.name);
      final sip = _findBlock(sheet, 'monthly sip tracker', 'fund name');
      final perf = _findBlock(sheet, 'monthly performance tracker', 'month');
      final div = _findBlock(sheet, 'monthly dividend tracker', 'fund name');
      if (sip != null || perf != null || div != null) {
        foundAnyTracker = true;
      }
      if (sip == null) {
        if (perf != null || div != null) {
          warnings.add(
            "No monthly SIP tracker found on sheet '${sheet.name}'.",
          );
        }
        continue;
      }
      final seen = <String>{};
      final sipNames = <String>[];
      for (var r = sip.headerRow + 1; r <= sip.headerRow + _maxRows; r++) {
        final name = sheet.text(r, sip.nameCol);
        if (name == null || name.isEmpty || _isTotal(name)) {
          break;
        }
        sipNames.add(name);
        if (name.length > _maxNameLength) {
          warnings.add(
            'Skipped a row on sheet ${sheet.name}: the name is longer '
            'than $_maxNameLength characters.',
          );
          continue;
        }
        final holding = canonical(name);
        if (!seen.add(_key(name))) {
          warnings.add(
            "'$name' appears more than once on sheet ${sheet.name}; "
            'amounts from both rows are imported.',
          );
        }
        if (sheet == earliest) {
          earliestSipKeys.add(_key(name));
          final paisa = _amount(
            sheet.cell(r, sip.extraCol ?? -1),
            warnings,
            '${sheet.name} $holding opening value',
          );
          if (paisa != null) {
            contributions.add(
              ParsedAmount(
                holdingName: holding,
                date: DateTime(year - 1, 12, 31),
                paisa: paisa,
              ),
            );
          }
        }
        _readMonths(sheet, r, sip, year, holding, contributions, warnings);
      }
      sipNamesBySheet[sheet.name] = sipNames;
    }

    for (final sheet in sheets) {
      final year = int.parse(sheet.name);
      final perf = _findBlock(sheet, 'monthly performance tracker', 'month');
      if (perf != null && perf.extraCol != null) {
        for (var r = perf.headerRow + 1; r <= perf.headerRow + 12; r++) {
          final label = sheet.text(r, perf.nameCol);
          final month = label == null ? null : _monthIndex(label);
          if (month == null) {
            break;
          }
          final paisa = _amount(
            sheet.cell(r, perf.extraCol!),
            warnings,
            '${sheet.name} ${_months[month - 1]} portfolio value',
          );
          if (paisa != null) {
            valuations[YearMonth(year, month)] = paisa;
          }
        }
      }

      final div = _findBlock(
        sheet,
        'monthly dividend tracker',
        'fund name',
        extra: (t) => t.startsWith('prior'),
      );
      if (div == null) {
        continue;
      }
      final sipNames = sipNamesBySheet[sheet.name] ?? const <String>[];
      for (var i = 0; i < _maxRows; i++) {
        final r = div.headerRow + 1 + i;
        final cells = sheet.rows[r];
        if (cells == null || cells.isEmpty) {
          break;
        }
        var name = sheet.text(r, div.nameCol);
        if (_isTotal(name)) {
          break;
        }
        String? positionWarning;
        if (name == null || name.isEmpty) {
          if (i < sipNames.length) {
            name = sipNames[i];
            positionWarning =
                'Dividend row ${i + 1} on sheet ${sheet.name} matched to '
                "'$name' by position.";
          } else {
            warnings.add(
              'Skipped a dividend row on sheet ${sheet.name} with no name.',
            );
            continue;
          }
        }
        if (name.length > _maxNameLength) {
          warnings.add(
            'Skipped a dividend row on sheet ${sheet.name}: the name is '
            'longer than $_maxNameLength characters.',
          );
          continue;
        }
        final holding = canonical(name);
        final importedBefore = dividends.length;
        if (sheet == earliest) {
          final paisa = _amount(
            sheet.cell(r, div.extraCol ?? -1),
            warnings,
            '${sheet.name} $holding opening dividend',
          );
          if (paisa != null) {
            dividends.add(
              ParsedAmount(
                holdingName: holding,
                date: DateTime(year - 1, 12, 31),
                paisa: paisa,
              ),
            );
          }
        }
        _readMonths(sheet, r, div, year, holding, dividends, warnings);
        if (positionWarning != null && dividends.length > importedBefore) {
          warnings.add(positionWarning);
        }
      }
    }

    if (!foundAnyTracker) {
      return ParsedPortfolio(
        sheetsRead: sheets.map((s) => s.name).toList(),
        errors: const ['No investment trackers found in this file.'],
      );
    }

    final holdings = _holdings(
      order.map((k) => names[k]!).toList(),
      sheets,
      earliestSipKeys,
      warnings,
    );

    return ParsedPortfolio(
      holdings: holdings,
      contributions: contributions,
      dividends: dividends,
      valuations: valuations,
      sheetsRead: sheets.map((s) => s.name).toList(),
      warnings: warnings,
    );
  }

  static List<ParsedHolding> _holdings(
    List<String> holdingNames,
    List<XlsxSheet> sheets,
    List<String> earliestSipKeys,
    List<String> warnings,
  ) {
    final summary = <(String, String)>[];
    for (final sheet in sheets) {
      final found = _readSummary(sheet);
      if (found != null) {
        summary.addAll(found);
        break;
      }
    }
    if (summary.isEmpty) {
      warnings.add('Categories not found; holdings will be set to Other.');
    }
    final byPosition =
        summary.isNotEmpty && summary.length == earliestSipKeys.length;
    return [
      for (final name in holdingNames)
        ParsedHolding(
          name: name,
          category: _resolveCategory(
            name,
            summary,
            byPosition ? earliestSipKeys : null,
            warnings,
          ),
        ),
    ];
  }

  static HoldingCategory _resolveCategory(
    String name,
    List<(String, String)> summary,
    List<String>? positionKeys,
    List<String> warnings,
  ) {
    if (summary.isEmpty) {
      return HoldingCategory.other;
    }
    final key = _key(name);
    for (final entry in summary) {
      if (_key(entry.$1) == key) {
        return _category(entry.$2);
      }
    }
    final index = positionKeys?.indexOf(key) ?? -1;
    if (index >= 0) {
      final entry = summary[index];
      warnings.add("'$name' matched to '${entry.$1}' by position.");
      return _category(entry.$2);
    }
    warnings.add("No category found for '$name'; set to Other.");
    return HoldingCategory.other;
  }

  static List<(String, String)>? _readSummary(XlsxSheet sheet) {
    final nameCell = sheet.find(
      (t) => _norm(t) == 'investment name',
      toRow: 30,
    );
    if (nameCell == null) {
      return null;
    }
    final categoryCell = sheet.find(
      (t) => _norm(t) == 'category',
      fromRow: nameCell.row,
      toRow: nameCell.row,
    );
    if (categoryCell == null) {
      return null;
    }
    final result = <(String, String)>[];
    for (var r = nameCell.row + 1; r <= nameCell.row + _maxRows; r++) {
      final name = sheet.text(r, nameCell.col);
      if (name == null || name.isEmpty || _isTotal(name)) {
        break;
      }
      result.add((name, sheet.text(r, categoryCell.col) ?? ''));
    }
    return result.isEmpty ? null : result;
  }

  static _Block? _findBlock(
    XlsxSheet sheet,
    String anchor,
    String headerLabel, {
    bool Function(String text)? extra,
  }) {
    final anchorCell = sheet.find((t) => _norm(t).startsWith(anchor), col: 0);
    if (anchorCell == null) {
      return null;
    }
    final header = sheet.find(
      (t) => _norm(t) == headerLabel,
      fromRow: anchorCell.row + 1,
      toRow: anchorCell.row + 3,
    );
    if (header == null) {
      return null;
    }
    final cells = sheet.rows[header.row] ?? const <int, XlsxCell>{};
    final monthCols = <int, int>{};
    int? extraCol;
    for (final entry in cells.entries) {
      final text = entry.value.displayText;
      if (text == null || entry.key <= header.col || _isTotal(text)) {
        continue;
      }
      final month = _monthIndex(text);
      if (month != null) {
        monthCols[month] = entry.key;
        continue;
      }
      final test =
          extra ??
          (headerLabel == 'month'
              ? (String t) => t.startsWith('portfolio value')
              : (String t) => t.startsWith('initial'));
      if (extraCol == null && test(_norm(text))) {
        extraCol = entry.key;
      }
    }
    return _Block(
      headerRow: header.row,
      nameCol: header.col,
      monthCols: monthCols,
      extraCol: extraCol,
    );
  }

  static void _readMonths(
    XlsxSheet sheet,
    int row,
    _Block block,
    int year,
    String holding,
    List<ParsedAmount> into,
    List<String> warnings,
  ) {
    for (final entry in block.monthCols.entries) {
      final paisa = _amount(
        sheet.cell(row, entry.value),
        warnings,
        '${sheet.name} $holding ${_months[entry.key - 1]}',
      );
      if (paisa != null) {
        into.add(
          ParsedAmount(
            holdingName: holding,
            date: DateTime(year, entry.key, 1),
            paisa: paisa,
          ),
        );
      }
    }
  }

  /// Returns paisa for a typed-in positive amount, else null (formulas, zero
  /// and blanks are skipped silently; negatives and absurd values warn).
  static int? _amount(XlsxCell? cell, List<String> warnings, String where) {
    if (cell == null || cell.isFormula) {
      return null;
    }
    final number = cell.number;
    if (number != null) {
      if (!number.isFinite || number == 0) {
        return null;
      }
      if (number < 0) {
        warnings.add('Skipped a negative amount.');
        return null;
      }
      final paisa = (number * 100).round();
      if (paisa > MoneyParser.maxRupees * 100) {
        warnings.add('Skipped an amount that is too large.');
        return null;
      }
      return paisa;
    }
    final text = cell.displayText;
    if (text == null || text.isEmpty) {
      return null;
    }
    final paisa = MoneyParser.parseToPaisa(text, allowZero: true);
    if (paisa == null) {
      warnings.add(
        text.trim().startsWith('-')
            ? 'Skipped a negative amount.'
            : "Skipped '$text' in $where: not a valid amount.",
      );
      return null;
    }
    return paisa == 0 ? null : paisa;
  }
}

class _Block {
  const _Block({
    required this.headerRow,
    required this.nameCol,
    required this.monthCols,
    required this.extraCol,
  });

  final int headerRow;
  final int nameCol;
  final Map<int, int> monthCols;
  final int? extraCol;
}
