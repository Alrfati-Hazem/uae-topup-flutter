import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_logger/easy_logger.dart';
import 'package:material_ui/material_ui.dart';

import '../../gen/translations/codegen_loader.g.dart';
import '../di/injection.dart';
import '../services/error_handler_service.dart';
import 'core_app.dart';

const supportedLocales = [Locale('en'), Locale('ar')];

Future<void> initApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  EasyLocalization.logger.enableLevels = [
    LevelMessages.warning,
    LevelMessages.error,
  ];
  await EasyLocalization.ensureInitialized();

  await initDependencies();

  getIt<ErrorHandlerService>().setupGlobalErrorHandlers();

  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales,
      fallbackLocale: supportedLocales.first,
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      child: const CoreApp(),
    ),
  );
}
