import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/di/injection.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/beneficiaries/domain/entities/beneficiary.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/add_beneficiary_use_case.dart';
import 'package:uae_topup/features/beneficiaries/presentation/bloc/add_beneficiary/add_beneficiary_cubit.dart';
import 'package:uae_topup/features/beneficiaries/presentation/widgets/add_beneficiary_sheet.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

class _MockAdd extends Mock implements AddBeneficiaryUseCase {}

void main() {
  late _MockAdd addBeneficiary;
  Beneficiary? result;

  setUpAll(() {
    registerFallbackValue(
      const AddBeneficiaryParams(
        nickname: '',
        phoneNumber: '',
        existingBeneficiaries: [],
      ),
    );
  });

  setUp(() async {
    await getIt.reset();
    addBeneficiary = _MockAdd();
    getIt.registerFactory(() => AddBeneficiaryCubit(addBeneficiary));
    result = null;
  });

  Future<void> openSheet(WidgetTester tester) async {
    await pumpLocalizedApp(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            result = await showAddBeneficiarySheet(
              context,
              existingBeneficiaries: [buildBeneficiary()],
            );
          },
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextField, label);

  testWidgets('shows field errors on submit and does not call the API', (
    tester,
  ) async {
    await openSheet(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Add beneficiary'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a nickname.'), findsOneWidget);
    expect(find.text('Enter a mobile number.'), findsOneWidget);
    verifyNever(() => addBeneficiary(any()));
  });

  testWidgets('limits the nickname to 20 characters', (tester) async {
    await openSheet(tester);
    await tester.enterText(field('Nickname'), 'a' * 25);
    await tester.pump();

    expect(find.text('a' * 20), findsOneWidget);
    expect(find.text('a' * 21), findsNothing);
    expect(find.text('20/20'), findsOneWidget);
  });

  testWidgets('flags a duplicate number while typing', (tester) async {
    await openSheet(tester);
    await tester.enterText(field('UAE mobile number'), '0501234567');
    await tester.pump();

    expect(
      find.text('This number is already one of your beneficiaries.'),
      findsOneWidget,
    );
  });

  testWidgets('valid input submits and closes with the new beneficiary', (
    tester,
  ) async {
    final created = buildBeneficiary(
      id: 'ben_9',
      nickname: 'Sara',
      phoneNumber: '+971522223344',
    );
    when(() => addBeneficiary(any())).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: created)),
    );
    await openSheet(tester);

    await tester.enterText(field('Nickname'), 'Sara');
    await tester.enterText(field('UAE mobile number'), '+971 52 222 3344');
    await tester.tap(find.widgetWithText(FilledButton, 'Add beneficiary'));
    await tester.pumpAndSettle();

    final params =
        verify(() => addBeneficiary(captureAny())).captured.single
            as AddBeneficiaryParams;
    expect(params.nickname, 'Sara');
    expect(params.phoneNumber, '522223344');
    expect(result, created);
    expect(find.byType(AddBeneficiarySheet), findsNothing);
  });
}
