import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('Arabic renders material widgets with Arabic localizations', (
    tester,
  ) async {
    late MaterialLocalizations localizations;
    late TextDirection direction;

    await pumpLocalizedApp(
      tester,
      Builder(
        builder: (context) {
          localizations = MaterialLocalizations.of(context);
          direction = Directionality.of(context);
          return const Column(children: [BackButton(), TextField()]);
        },
      ),
      locale: const Locale('ar'),
    );

    expect(tester.takeException(), isNull);
    expect(direction, TextDirection.rtl);
    expect(localizations.okButtonLabel, isNot('OK'));
  });
}
