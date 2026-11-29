import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/format/percent_formatter.dart';

void main() {
  test('formats with two decimals', () {
    expect(PercentFormatter.format(0.31026), '31.03%');
  });

  test('signed output', () {
    expect(PercentFormatter.format(0.0128, signed: true), '+1.28%');
    expect(PercentFormatter.format(-0.0458, signed: true), '-4.58%');
    expect(PercentFormatter.format(0, signed: true), '0.00%');
  });

  test('null is a dash', () {
    expect(PercentFormatter.format(null), '–');
  });

  test('tiny negatives that round to zero have no minus sign', () {
    expect(PercentFormatter.format(-0.00001), '0.00%');
    expect(PercentFormatter.format(-0.00001, signed: true), '0.00%');
  });
}
