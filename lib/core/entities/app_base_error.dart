import 'package:equatable/equatable.dart';

import '../../gen/translations/locale_keys.g.dart';

enum AppErrorType {
  network,
  timeout,
  validation,
  server,
  cancelled,
  unknown,
}

class AppBaseError extends Equatable {
  final AppErrorType type;
  final String title;
  final String message;
  final bool isServerMessage;
  final int? statusCode;
  final String? codeBE;
  final bool isSilent;

  const AppBaseError({
    required this.type,
    required this.title,
    required this.message,
    this.isServerMessage = false,
    this.statusCode,
    this.codeBE,
    this.isSilent = false,
  });

  const AppBaseError.network()
    : this(
        type: AppErrorType.network,
        title: LocaleKeys.errors_network_title,
        message: LocaleKeys.errors_network_message,
      );

  const AppBaseError.timeout()
    : this(
        type: AppErrorType.timeout,
        title: LocaleKeys.errors_timeout_title,
        message: LocaleKeys.errors_timeout_message,
      );

  const AppBaseError.cancelled()
    : this(
        type: AppErrorType.cancelled,
        title: '',
        message: '',
        isSilent: true,
      );

  const AppBaseError.unknown([int? statusCode])
    : this(
        type: AppErrorType.unknown,
        title: LocaleKeys.errors_general_title,
        message: LocaleKeys.errors_general_message,
        statusCode: statusCode,
      );

  const AppBaseError.validation({
    required String message,
    String? codeBE,
    String title = LocaleKeys.errors_validation_title,
  }) : this(
         type: AppErrorType.validation,
         title: title,
         message: message,
         codeBE: codeBE,
       );

  bool get isConnectivityIssue =>
      type == AppErrorType.network || type == AppErrorType.timeout;

  @override
  List<Object?> get props => [
    type,
    title,
    message,
    isServerMessage,
    statusCode,
    codeBE,
    isSilent,
  ];
}
