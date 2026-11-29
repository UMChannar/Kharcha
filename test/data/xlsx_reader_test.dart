import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/data/import/xlsx_reader.dart';

import '../support/xlsx_fixture_builder.dart';

void main() {
  Uint8List sample({bool absolute = false}) {
    final book = XlsxFixtureBuilder();
    final s = book.addSheet('2026');
    s.text('A1', 'Shared');
    s.richText('A2', ['Rich ', 'text']);
    s.inlineText('A3', 'Inline');
    s.formulaText('A4', '=A1', 'Cached name');
    s.number('B1', 12.5);
    s.formulaNumber('B2', 'B1*2', 25);
    book.addSheet('Notes').text('A1', 'ignored');
    return book.build(absoluteTargets: absolute);
  }

  test('reads shared, rich, inline and cached formula strings', () {
    final sheet = XlsxReader.read(sample()).sheet('2026')!;
    expect(sheet.text(1, 0), 'Shared');
    expect(sheet.text(2, 0), 'Rich text');
    expect(sheet.text(3, 0), 'Inline');
    expect(sheet.text(4, 0), 'Cached name');
    expect(sheet.cell(4, 0)!.isFormula, isTrue);
  });

  test('literal numbers are readable and formula numbers are flagged', () {
    final sheet = XlsxReader.read(sample()).sheet('2026')!;
    expect(sheet.cell(1, 1)!.literalNumber, 12.5);
    final formula = sheet.cell(2, 1)!;
    expect(formula.isFormula, isTrue);
    expect(formula.number, 25);
    expect(formula.literalNumber, isNull);
  });

  test('includeSheet filters sheets', () {
    final book = XlsxReader.read(
      sample(),
      includeSheet: (name) => name == '2026',
    );
    expect(book.sheets.map((s) => s.name), ['2026']);
  });

  test('a leading slash in a relationship target resolves', () {
    final sheet = XlsxReader.read(sample(absolute: true)).sheet('2026')!;
    expect(sheet.text(1, 0), 'Shared');
  });

  test('random bytes are rejected with a friendly message', () {
    expect(
      () => XlsxReader.read(Uint8List.fromList(List.filled(64, 7))),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          contains("isn't an Excel workbook"),
        ),
      ),
    );
  });

  test('an empty zip is rejected', () {
    final empty = ZipEncoder().encodeBytes(Archive());
    expect(
      () => XlsxReader.read(empty),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          contains("isn't an Excel workbook"),
        ),
      ),
    );
  });

  test('declared uncompressed sizes over the limits are rejected', () {
    expect(
      () => XlsxReader.checkUncompressedSizes([XlsxReader.maxEntryBytes + 1]),
      throwsA(isA<AppException>()),
    );
    expect(
      () => XlsxReader.checkUncompressedSizes(
        List.filled(3, XlsxReader.maxEntryBytes),
      ),
      throwsA(
        isA<AppException>().having(
          (e) => e.message,
          'message',
          'This file is too large to import',
        ),
      ),
    );
    expect(
      () => XlsxReader.checkUncompressedSizes([1024, 2048]),
      returnsNormally,
    );
  });
}
