import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/money/money_parser.dart';

void main() {
  test('valid inputs', () {
    expect(MoneyParser.parseToPaisa('1,234'), 123400);
    expect(MoneyParser.parseToPaisa('12.5'), 1250);
    expect(MoneyParser.parseToPaisa('Rs 250'), 25000);
    expect(MoneyParser.parseToPaisa('  0.05 '), 5);
    expect(MoneyParser.parseToPaisa('Rs. 250'), 25000);
    expect(MoneyParser.parseToPaisa('Rs.250'), 25000);
    expect(MoneyParser.parseToPaisa('RS. 250'), 25000);
    expect(MoneyParser.parseToPaisa('1,234,567'), 123456700);
    expect(MoneyParser.parseToPaisa('12,34,567'), 123456700);
    expect(MoneyParser.parseToPaisa('1,234.50'), 123450);
  });

  test('zero and misplaced commas are rejected', () {
    expect(MoneyParser.parseToPaisa('0'), isNull);
    expect(MoneyParser.parseToPaisa('0.00'), isNull);
    expect(MoneyParser.parseToPaisa('1,2,3'), isNull);
    expect(MoneyParser.parseToPaisa(',123'), isNull);
    expect(MoneyParser.parseToPaisa('12,34'), isNull);
    expect(MoneyParser.parseToPaisa('1,23,4567'), isNull);
  });

  test('invalid inputs', () {
    expect(MoneyParser.parseToPaisa('12.345'), isNull);
    expect(MoneyParser.parseToPaisa('-5'), isNull);
    expect(MoneyParser.parseToPaisa(''), isNull);
    expect(MoneyParser.parseToPaisa('abc'), isNull);
    expect(MoneyParser.parseToPaisa('10000000001'), isNull);
  });

  test('commas after the decimal point are rejected', () {
    expect(MoneyParser.parseToPaisa('1,000.5,0'), isNull);
    expect(MoneyParser.parseToPaisa('1,000.50'), 100050);
    expect(MoneyParser.parseToPaisa('1,23,456'), 12345600);
  });

  test('maximum is accepted', () {
    expect(MoneyParser.parseToPaisa('10000000000'), 1000000000000);
  });

  test('zero is rejected unless allowZero is set', () {
    expect(MoneyParser.parseToPaisa('0'), isNull);
    expect(MoneyParser.parseToPaisa('0', allowZero: true), 0);
    expect(MoneyParser.parseToPaisa('abc', allowZero: true), isNull);
  });
}
