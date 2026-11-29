import 'package:kharcha/core/errors/app_exception.dart';

class SalaryAlreadyProcessedException extends AppException {
  const SalaryAlreadyProcessedException()
    : super("This month's salary has already been recorded.");
}
