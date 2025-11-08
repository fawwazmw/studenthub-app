import '../exceptions/http_exception.dart';
import '../widgets/app_toast.dart';

class ErrorHelper {
  ErrorHelper._();

  /// Show toast notification based on error type and status code
  static void showErrorToast(String errorMessage, {int? statusCode}) {
    switch (statusCode) {
      case 400:
        AppToast.error(errorMessage);
        break;
      case 401:
        AppToast.error('🔒 $errorMessage');
        break;
      case 403:
        AppToast.error('🚫 $errorMessage');
        break;
      case 404:
        AppToast.warning(errorMessage);
        break;
      case 409:
        AppToast.warning(errorMessage);
        break;
      case 422:
        AppToast.error(errorMessage);
        break;
      case 500:
      case 502:
      case 503:
      case 504:
        AppToast.error('⚠️ $errorMessage');
        break;
      default:
        if (statusCode == null) {
          AppToast.error('🌐 $errorMessage');
        } else {
          AppToast.error(errorMessage);
        }
    }
  }

  /// Extract status code from AppException
  static int? getStatusCode(Exception e) {
    if (e is AppException) {
      return e.code;
    }
    return null;
  }

  /// Get user-friendly error message with status code context
  static String getUserFriendlyMessage(String errorMessage, int? statusCode) {
    // Message from backend is already user-friendly
    // Just add context icons for better UX
    switch (statusCode) {
      case 401:
        return '🔒 $errorMessage';
      case 403:
        return '🚫 $errorMessage';
      case 500:
      case 502:
      case 503:
      case 504:
        return '⚠️ $errorMessage';
      default:
        return errorMessage;
    }
  }
}
