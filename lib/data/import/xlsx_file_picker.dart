import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/import/xlsx_reader.dart';

/// Lets the user choose an .xlsx file. A plain class so tests can fake it.
class XlsxFilePicker {
  const XlsxFilePicker();

  static const XTypeGroup _xlsx = XTypeGroup(
    label: 'Excel workbook',
    extensions: ['xlsx'],
    mimeTypes: [
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    ],
    uniformTypeIdentifiers: ['org.openxmlformats.spreadsheetml.sheet'],
  );

  /// Returns the file bytes, or null if the user cancelled.
  Future<Uint8List?> pick() async {
    final file = await openFile(acceptedTypeGroups: const [_xlsx]);
    if (file == null) {
      return null;
    }
    if (await file.length() > XlsxReader.maxBytes) {
      throw const AppException('This file is too large to import');
    }
    return file.readAsBytes();
  }
}
