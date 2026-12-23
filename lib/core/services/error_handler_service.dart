import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

class ErrorContext {
  final String feature;
  final String action;
  final Map<String, Object?> additionalData;

  const ErrorContext({
    required this.feature,
    required this.action,
    this.additionalData = const {},
  });

  @override
  String toString() => '[$feature/$action] $additionalData';
}

@lazySingleton
class ErrorHandlerService {
  void handleError(
    Object error, {
    StackTrace? stackTrace,
    ErrorContext? context,
  }) {
    developer.log(
      '${context ?? ''} $error',
      name: 'ErrorHandler',
      error: error,
      stackTrace: stackTrace,
    );
  }

  void setupGlobalErrorHandlers() {
    final previousOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      handleError(
        details.exception,
        stackTrace: details.stack,
        context: const ErrorContext(feature: 'flutter', action: 'onError'),
      );
      previousOnError?.call(details);
    };

    PlatformDispatcher.instance.onError = (error, stackTrace) {
      handleError(
        error,
        stackTrace: stackTrace,
        context: const ErrorContext(feature: 'platform', action: 'onError'),
      );
      return true;
    };
  }
}
