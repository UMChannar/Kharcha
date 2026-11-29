import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/money/basis_points.dart';

void main() {
  group('parse', () {
    test('accepts whole and decimal percents', () {
      expect(BasisPoints.parse('10'), 1000);
      expect(BasisPoints.parse('12.5'), 1250);
      expect(BasisPoints.parse('12.55'), 1255);
      expect(BasisPoints.parse('0.01'), 1);
      expect(BasisPoints.parse('100'), 10000);
    });

    test('rejects invalid input', () {
      expect(BasisPoints.parse('100.01'), isNull);
      expect(BasisPoints.parse('12.345'), isNull);
      expect(BasisPoints.parse(''), isNull);
      expect(BasisPoints.parse('0'), isNull);
      expect(BasisPoints.parse('1,5'), isNull);
      expect(BasisPoints.parse('-5'), isNull);
    });
  });

  group('format', () {
    test('trims trailing zeros', () {
      expect(BasisPoints.format(1000), '10%');
      expect(BasisPoints.format(1250), '12.5%');
      expect(BasisPoints.format(1255), '12.55%');
      expect(BasisPoints.format(1), '0.01%');
    });

    test('round-trips with parse', () {
      for (final bp in [1, 50, 1000, 1250, 1255, 10000]) {
        expect(
          BasisPoints.parse(BasisPoints.format(bp).replaceAll('%', '')),
          bp,
        );
      }
    });
  });

  test('applyTo rounds half up in integers', () {
    expect(BasisPoints.applyTo(10000005, 1000), 1000001);
    expect(BasisPoints.applyTo(8533300, 1250), 1066663);
    expect(BasisPoints.applyTo(15000000, 1000), 1500000);
  });
}
