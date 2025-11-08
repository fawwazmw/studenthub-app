import '../exceptions/http_exception.dart';

mixin ExceptionHandlerMixin {
  String friendlyMessage(Object error) {
    if (error is AppException) return error.message;
    return 'Terjadi kesalahan. Silakan coba lagi.';
  }
}

