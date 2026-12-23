import '../errors/top_up_errors.dart';
import 'app_base_error.dart';

class AppErrorResolver {
  const AppErrorResolver._();

  static AppBaseError resolve({
    required int? statusCode,
    String? codeBE,
    String? serverMessage,
  }) {
    final localizedMessage = codeBE == null ? null : topUpErrorMessages[codeBE];
    final isServerError = statusCode != null && statusCode >= 500;

    if (localizedMessage != null) {
      return AppBaseError(
        type: isServerError ? AppErrorType.server : AppErrorType.validation,
        title: isServerError
            ? const AppBaseError.unknown().title
            : const AppBaseError.validation(message: '').title,
        message: localizedMessage,
        statusCode: statusCode,
        codeBE: codeBE,
      );
    }

    if (!isServerError && serverMessage != null && serverMessage.isNotEmpty) {
      return AppBaseError(
        type: AppErrorType.validation,
        title: const AppBaseError.validation(message: '').title,
        message: serverMessage,
        isServerMessage: true,
        statusCode: statusCode,
        codeBE: codeBE,
      );
    }

    final unknown = AppBaseError.unknown(statusCode);
    return AppBaseError(
      type: AppErrorType.server,
      title: unknown.title,
      message: unknown.message,
      statusCode: statusCode,
      codeBE: codeBE,
    );
  }
}
