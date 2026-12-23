import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/beneficiaries/domain/repositories/beneficiaries_repository.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/add_beneficiary_use_case.dart';

import '../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements BeneficiariesRepository {}

void main() {
  late _MockRepository repository;
  late AddBeneficiaryUseCase useCase;

  setUp(() {
    repository = _MockRepository();
    useCase = AddBeneficiaryUseCase(repository);
  });

  String? codeOf(ApiResult<Object?> result) =>
      result is ApiFailure ? result.error.codeBE : null;

  test('sends a trimmed nickname and an E.164 number', () async {
    when(
      () => repository.addBeneficiary(
        nickname: any(named: 'nickname'),
        phoneNumber: any(named: 'phoneNumber'),
      ),
    ).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: buildBeneficiary())),
    );

    await useCase(
      const AddBeneficiaryParams(
        nickname: '  Mom  ',
        phoneNumber: '050 123 4567',
        existingBeneficiaries: [],
      ),
    );

    verify(
      () => repository.addBeneficiary(
        nickname: 'Mom',
        phoneNumber: '+971501234567',
      ),
    ).called(1);
  });

  test('blocks a 6th active beneficiary without calling the API', () async {
    final result = await useCase(
      AddBeneficiaryParams(
        nickname: 'Sixth',
        phoneNumber: '0509999999',
        existingBeneficiaries: buildBeneficiaries(5),
      ),
    );

    expect(codeOf(result), TopUpErrorCodes.beneficiaryLimitReached);
    verifyZeroInteractions(repository);
  });

  test('blocks a nickname over 20 characters', () async {
    final result = await useCase(
      AddBeneficiaryParams(
        nickname: 'a' * 21,
        phoneNumber: '0501234567',
        existingBeneficiaries: const [],
      ),
    );
    expect(codeOf(result), TopUpErrorCodes.invalidNickname);
  });

  test('blocks invalid and duplicate numbers', () async {
    final invalid = await useCase(
      const AddBeneficiaryParams(
        nickname: 'Mom',
        phoneNumber: '041234567',
        existingBeneficiaries: [],
      ),
    );
    final duplicate = await useCase(
      AddBeneficiaryParams(
        nickname: 'Mom',
        phoneNumber: '0501234567',
        existingBeneficiaries: [buildBeneficiary()],
      ),
    );

    expect(codeOf(invalid), TopUpErrorCodes.invalidPhoneNumber);
    expect(codeOf(duplicate), TopUpErrorCodes.duplicateBeneficiary);
    verifyZeroInteractions(repository);
  });
}
