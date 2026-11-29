import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/text/name_rules.dart';

void main() {
  test('same ignores case, accents-aware case and surrounding spaces', () {
    expect(NameRules.same('Café', 'CAFÉ'), isTrue);
    expect(NameRules.same('  food ', 'Food'), isTrue);
    expect(NameRules.same('Food', 'Fuel'), isFalse);
  });

  test('validate trims and enforces length', () {
    expect(NameRules.validate('  Food  ', maxLength: 40), 'Food');
    expect(
      () => NameRules.validate('   ', maxLength: 40),
      throwsA(isA<AppException>()),
    );
    expect(
      () => NameRules.validate('a' * 61, maxLength: 60),
      throwsA(isA<AppException>()),
    );
    expect(NameRules.validate('a' * 60, maxLength: 60).length, 60);
  });
}
