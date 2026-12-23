import 'package:easy_localization/easy_localization.dart';

import '../entities/app_base_error.dart';

extension AppBaseErrorTextX on AppBaseError {
  String get localizedTitle => title.isEmpty ? '' : title.tr();

  String get localizedMessage => isServerMessage ? message : message.tr();
}
