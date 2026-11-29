import 'package:flutter_test/flutter_test.dart';
import 'package:kharcha/core/errors/app_exception.dart';
import 'package:kharcha/core/errors/user_message.dart';

void main() {
  test('AppException returns its message', () {
    expect(userMessage(const AppException('Nope')), 'Nope');
  });

  test('Exception prefix is stripped', () {
    expect(userMessage(Exception('x')), 'x');
  });

  test('other errors use generic text', () {
    expect(userMessage(StateError('boom')), genericErrorMessage);
  });
}
