import 'package:kharcha/data/import/xlsx_sheet.dart';

class XlsxWorkbook {
  const XlsxWorkbook(this.sheets);

  final List<XlsxSheet> sheets;

  XlsxSheet? sheet(String name) {
    for (final s in sheets) {
      if (s.name == name) {
        return s;
      }
    }
    return null;
  }
}
