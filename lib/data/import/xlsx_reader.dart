import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/import/xlsx_cell.dart';
import 'package:kharcha/data/import/xlsx_sheet.dart';
import 'package:kharcha/data/import/xlsx_workbook.dart';
import 'package:xml/xml.dart';

/// Reads the raw cells of an .xlsx file (a zip of XML files). Formula cells
/// keep their cached result and are flagged so callers can ignore them.
class XlsxReader {
  const XlsxReader._();

  static const int maxBytes = 20 * 1024 * 1024;
  static const int maxEntryBytes = 100 * 1024 * 1024;
  static const int maxTotalBytes = 200 * 1024 * 1024;

  static const String _notWorkbook =
      "This file isn't an Excel workbook (.xlsx). Open it in Excel or Numbers, "
      'save as .xlsx, and try again.';

  static XlsxWorkbook read(
    Uint8List bytes, {
    bool Function(String sheetName)? includeSheet,
  }) {
    if (bytes.length > maxBytes) {
      throw const AppException('This file is too large to import');
    }
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } catch (_) {
      throw const AppException(_notWorkbook);
    }
    checkUncompressedSizes(archive.files.map((f) => f.size));
    final workbookXml = _parse(archive, 'xl/workbook.xml');
    if (workbookXml == null) {
      throw const AppException(_notWorkbook);
    }
    final targets = _relationshipTargets(
      _parse(archive, 'xl/_rels/workbook.xml.rels'),
    );
    final shared = _sharedStrings(_parse(archive, 'xl/sharedStrings.xml'));

    final sheets = <XlsxSheet>[];
    for (final sheet in _descendants(workbookXml, 'sheet')) {
      final name = sheet.getAttribute('name');
      if (name == null || (includeSheet != null && !includeSheet(name))) {
        continue;
      }
      final target = targets[_relId(sheet)];
      if (target == null) {
        continue;
      }
      final doc = _parse(archive, target);
      if (doc == null) {
        continue;
      }
      sheets.add(XlsxSheet(name: name, rows: _readRows(doc, shared)));
    }
    return XlsxWorkbook(sheets);
  }

  /// Rejects zip bombs using the sizes declared in the archive, before any
  /// content is decompressed.
  static void checkUncompressedSizes(Iterable<int> sizes) {
    var total = 0;
    for (final size in sizes) {
      total += size;
      if (size > maxEntryBytes || total > maxTotalBytes) {
        throw const AppException('This file is too large to import');
      }
    }
  }

  static XmlDocument? _parse(Archive archive, String path) {
    final file = archive.findFile(path);
    if (file == null) {
      return null;
    }
    try {
      return XmlDocument.parse(utf8.decode(file.readBytes() ?? Uint8List(0)));
    } catch (_) {
      throw const AppException(_notWorkbook);
    }
  }

  static Iterable<XmlElement> _descendants(XmlNode node, String local) =>
      node.descendantElements.where((e) => e.name.local == local);

  static Iterable<XmlElement> _children(XmlNode node, String local) =>
      node.childElements.where((e) => e.name.local == local);

  static String? _relId(XmlElement sheet) {
    for (final a in sheet.attributes) {
      if (a.name.local == 'id') {
        return a.value;
      }
    }
    return null;
  }

  static Map<String, String> _relationshipTargets(XmlDocument? rels) {
    final result = <String, String>{};
    if (rels == null) {
      return result;
    }
    for (final rel in _descendants(rels, 'Relationship')) {
      final id = rel.getAttribute('Id');
      final target = rel.getAttribute('Target');
      if (id == null || target == null) {
        continue;
      }
      result[id] = target.startsWith('/') ? target.substring(1) : 'xl/$target';
    }
    return result;
  }

  static List<String> _sharedStrings(XmlDocument? doc) {
    if (doc == null) {
      return const [];
    }
    return _descendants(doc, 'si').map(_stringItemText).toList();
  }

  static String _stringItemText(XmlElement si) {
    final buffer = StringBuffer();
    void walk(XmlElement e) {
      for (final child in e.childElements) {
        final local = child.name.local;
        if (local == 'rPh') {
          continue;
        }
        if (local == 't') {
          buffer.write(child.innerText);
        } else {
          walk(child);
        }
      }
    }

    walk(si);
    return buffer.toString();
  }

  static Map<int, Map<int, XlsxCell>> _readRows(
    XmlDocument doc,
    List<String> shared,
  ) {
    final rows = <int, Map<int, XlsxCell>>{};
    var rowIndex = 0;
    for (final row in _descendants(doc, 'row')) {
      rowIndex = int.tryParse(row.getAttribute('r') ?? '') ?? rowIndex + 1;
      var col = -1;
      for (final c in _children(row, 'c')) {
        final ref = _parseRef(c.getAttribute('r'));
        col = ref ?? col + 1;
        final cell = _readCell(c, shared);
        if (cell != null) {
          rows.putIfAbsent(rowIndex, () => {})[col] = cell;
        }
      }
    }
    return rows;
  }

  static int? _parseRef(String? ref) {
    if (ref == null) {
      return null;
    }
    var col = 0;
    var seen = false;
    for (final unit in ref.toUpperCase().codeUnits) {
      if (unit < 65 || unit > 90) {
        break;
      }
      col = col * 26 + (unit - 64);
      seen = true;
    }
    return seen ? col - 1 : null;
  }

  static XlsxCell? _readCell(XmlElement c, List<String> shared) {
    final type = c.getAttribute('t');
    final isFormula = _children(c, 'f').isNotEmpty;
    final v = _children(c, 'v').map((e) => e.innerText).firstOrNull;
    String? text;
    double? number;
    switch (type) {
      case 's':
        final index = int.tryParse(v ?? '');
        if (index != null && index >= 0 && index < shared.length) {
          text = shared[index];
        }
      case 'str' || 'd':
        text = v;
      case 'inlineStr':
        final inline = _children(c, 'is').firstOrNull;
        text = inline == null ? null : _stringItemText(inline);
      case 'b':
        text = v == '1' ? 'TRUE' : 'FALSE';
      case 'e':
        break;
      default:
        number = v == null ? null : double.tryParse(v);
    }
    if (text == null && number == null) {
      return null;
    }
    return XlsxCell(text: text, number: number, isFormula: isFormula);
  }
}
