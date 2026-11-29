import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/money/money_formatter.dart';

void main() {
  test('zero and small amounts', () {
    expect(MoneyFormatter.format(0), 'Rs 0');
    expect(MoneyFormatter.format(100), 'Rs 1');
  });

  test('uses lakh grouping', () {
    expect(MoneyFormatter.format(123400), 'Rs 1,234');
    expect(MoneyFormatter.format(12345600), 'Rs 1,23,456');
    expect(MoneyFormatter.format(1000000000), 'Rs 1,00,00,000');
    expect(MoneyFormatter.format(10000000000), 'Rs 10,00,00,000');
  });

  test('negative amounts', () {
    expect(MoneyFormatter.format(-123400), '-Rs 1,234');
  });

  test('sub-rupee amounts that round to zero have no sign', () {
    expect(MoneyFormatter.format(-49), 'Rs 0');
    expect(MoneyFormatter.formatSigned(49), 'Rs 0');
    expect(MoneyFormatter.formatSigned(-49), 'Rs 0');
    expect(MoneyFormatter.format(-50), '-Rs 1');
    expect(MoneyFormatter.formatSigned(50), '+Rs 1');
  });

  test('formatPlain', () {
    expect(MoneyFormatter.formatPlain(null), '');
    expect(MoneyFormatter.formatPlain(25000), '250');
    expect(MoneyFormatter.formatPlain(25005), '250.05');
    expect(MoneyFormatter.formatPlain(1250), '12.50');
  });

  test('showPaisa', () {
    expect(MoneyFormatter.format(123450, showPaisa: true), 'Rs 1,234.50');
    expect(MoneyFormatter.format(5, showPaisa: true), 'Rs 0.05');
  });

  test('formatSigned', () {
    expect(MoneyFormatter.formatSigned(45000), '+Rs 450');
    expect(MoneyFormatter.formatSigned(-82500), '-Rs 825');
    expect(MoneyFormatter.formatSigned(0), 'Rs 0');
  });
}
