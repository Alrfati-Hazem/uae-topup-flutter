import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/models/base_status.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/add_beneficiary_use_case.dart';
import 'package:uae_topup/features/beneficiaries/domain/validators/beneficiary_validator.dart';
import 'package:uae_topup/features/beneficiaries/presentation/bloc/add_beneficiary/add_beneficiary_cubit.dart';

import '../../../helpers/fixtures.dart';

class _MockAdd extends Mock implements AddBeneficiaryUseCase {}

void main() {
  late _MockAdd addBeneficiary;
  late AddBeneficiaryCubit cubit;

  setUpAll(() {
    registerFallbackValue(
      const AddBeneficiaryParams(
        nickname: '',
        phoneNumber: '',
        existingBeneficiaries: [],
      ),
    );
  });

  setUp(() {
    addBeneficiary = _MockAdd();
    cubit = AddBeneficiaryCubit(addBeneficiary)..init([buildBeneficiary()]);
  });

  tearDown(() => cubit.close());

  test('errors stay hidden until the first submit', () async {
    expect(cubit.state.visibleNicknameError, isNull);
    await cubit.submit();
    expect(cubit.state.visibleNicknameError, NicknameError.empty);
    expect(cubit.state.visiblePhoneNumberError, PhoneNumberError.empty);
    verifyZeroInteractions(addBeneficiary);
  });

  test('duplicate numbers are flagged while typing', () {
    cubit.phoneNumberChanged('0501234567');
    expect(cubit.state.visiblePhoneNumberError, PhoneNumberError.duplicate);
  });

  test('valid form submits and exposes the created beneficiary', () async {
    final created = buildBeneficiary(
      id: 'ben_9',
      nickname: 'Sara',
      phoneNumber: '+971522223344',
    );
    when(() => addBeneficiary(any())).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: created)),
    );

    cubit
      ..nicknameChanged('Sara')
      ..phoneNumberChanged('052 222 3344');
    await cubit.submit();

    expect(cubit.state.submitStatus.isSuccess, isTrue);
    final params =
        verify(() => addBeneficiary(captureAny())).captured.single
            as AddBeneficiaryParams;
    expect(params.existingBeneficiaries, hasLength(1));
  });

  test('server rejection is kept in state for the sheet to show', () async {
    when(() => addBeneficiary(any())).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.network()),
    );
    cubit
      ..nicknameChanged('Sara')
      ..phoneNumberChanged('0522223344');
    await cubit.submit();

    expect(cubit.state.submitStatus.isFailure, isTrue);
    expect(cubit.state.nickname, 'Sara', reason: 'input is not lost');
  });
}
