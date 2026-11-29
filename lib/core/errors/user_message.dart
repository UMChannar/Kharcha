import 'package:kharcha/core/errors/app_exception.dart';

const String genericErrorMessage = 'Something went wrong. Please try again.';

String userMessage(Object error) {
  if (error is AppException) {
    return error.message;
  }
  if (error is Exception) {
    var text = error.toString().trim();
    if (text.startsWith('Exception:')) {
      text = text.substring('Exception:'.length).trim();
    }
    if (text.isNotEmpty &&
        !text.contains('\n') &&
        !text.contains('Instance of')) {
      return text;
    }
  }
  return genericErrorMessage;
}
