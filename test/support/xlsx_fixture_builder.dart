import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

String _escape(String s) => s
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

(int, int) _split(String ref) {
  final match = RegExp(r'^([A-Z]+)(\d+)$').firstMatch(ref)!;
  var col = 0;
  for (final unit in match.group(1)!.codeUnits) {
    col = col * 26 + (unit - 64);
  }
  return (int.parse(match.group(2)!), col);
}

class XlsxSheetBuilder {
  XlsxSheetBuilder._(this.name, this._intern);

  final String name;
  final int Function(String siXml) _intern;
  final Map<int, Map<int, String>> _cells = {};

  void _put(String ref, String xml) {
    final (row, col) = _split(ref);
    _cells.putIfAbsent(row, () => {})[col] = xml;
  }

  void number(String ref, num value) =>
      _put(ref, '<c r="$ref"><v>$value</v></c>');

  void text(String ref, String value) {
    final index = _intern('<si><t>${_escape(value)}</t></si>');
    _put(ref, '<c r="$ref" t="s"><v>$index</v></c>');
  }

  void richText(String ref, List<String> runs) {
    final xml = runs.map((r) => '<r><t>${_escape(r)}</t></r>').join();
    final index = _intern('<si>$xml</si>');
    _put(ref, '<c r="$ref" t="s"><v>$index</v></c>');
  }

  void inlineText(String ref, String value) => _put(
    ref,
    '<c r="$ref" t="inlineStr"><is><t>${_escape(value)}</t></is></c>',
  );

  /// A formula whose cached result is text. A null [cached] writes no value.
  void formulaText(String ref, String formula, String? cached) => _put(
    ref,
    '<c r="$ref" t="str"><f>${_escape(formula)}</f>'
    '${cached == null ? '' : '<v>${_escape(cached)}</v>'}</c>',
  );

  void formulaNumber(String ref, String formula, num cached) =>
      _put(ref, '<c r="$ref"><f>${_escape(formula)}</f><v>$cached</v></c>');

  String _xml() {
    final rows = _cells.keys.toList()..sort();
    final buffer = StringBuffer(
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
      '<sheetData>',
    );
    for (final r in rows) {
      buffer.write('<row r="$r">');
      final cols = _cells[r]!.keys.toList()..sort();
      for (final c in cols) {
        buffer.write(_cells[r]![c]);
      }
      buffer.write('</row>');
    }
    buffer.write('</sheetData></worksheet>');
    return buffer.toString();
  }
}

/// Builds a real .xlsx (a zip of XML parts) in memory for tests.
class XlsxFixtureBuilder {
  final List<XlsxSheetBuilder> _sheets = [];
  final List<String> _shared = [];

  XlsxSheetBuilder addSheet(String name) {
    final sheet = XlsxSheetBuilder._(name, (xml) {
      final existing = _shared.indexOf(xml);
      if (existing >= 0) {
        return existing;
      }
      _shared.add(xml);
      return _shared.length - 1;
    });
    _sheets.add(sheet);
    return sheet;
  }

  Uint8List build({bool absoluteTargets = false}) {
    final archive = Archive();
    void add(String path, String content) =>
        archive.add(ArchiveFile.bytes(path, utf8.encode(content)));

    add(
      '[Content_Types].xml',
      '<?xml version="1.0" encoding="UTF-8"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"></Types>',
    );
    final sheetEntries = StringBuffer();
    final rels = StringBuffer();
    for (var i = 0; i < _sheets.length; i++) {
      final n = i + 1;
      sheetEntries.write(
        '<sheet name="${_escape(_sheets[i].name)}" sheetId="$n" r:id="rId$n"/>',
      );
      final target = absoluteTargets
          ? '/xl/worksheets/sheet$n.xml'
          : 'worksheets/sheet$n.xml';
      rels.write(
        '<Relationship Id="rId$n" Type="worksheet" Target="$target"/>',
      );
      add('xl/worksheets/sheet$n.xml', _sheets[i]._xml());
    }
    add(
      'xl/workbook.xml',
      '<?xml version="1.0" encoding="UTF-8"?>'
          '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
          'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
          '<sheets>$sheetEntries</sheets></workbook>',
    );
    add(
      'xl/_rels/workbook.xml.rels',
      '<?xml version="1.0" encoding="UTF-8"?>'
          '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">$rels</Relationships>',
    );
    add(
      'xl/sharedStrings.xml',
      '<?xml version="1.0" encoding="UTF-8"?>'
          '<sst xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">${_shared.join()}</sst>',
    );
    return ZipEncoder().encodeBytes(archive);
  }
}
