import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/domain/repositories/top_up_repository.dart';
import 'package:uae_topup/features/top_up/domain/usecases/perform_top_up_use_case.dart';

import '../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements TopUpRepository {}

void main() {
  late _MockRepository repository;
  late PerformTopUpUseCase useCase;

  setUpAll(() => registerFallbackValue(Aed.zero));

  setUp(() {
    repository = _MockRepository();
    useCase = PerformTopUpUseCase(repository, const TopUpPolicy());
  });

  test('calls the API with the idempotency key when allowed', () async {
    final user = buildUser(balanceAed: 100);
    final beneficiary = buildBeneficiary();
    when(
      () => repository.topUp(
        beneficiaryId: any(named: 'beneficiaryId'),
        amount: any(named: 'amount'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer(
      (_) async => ApiResult.success(
        BaseResponse(
          data: buildReceipt(user: user, beneficiary: beneficiary),
        ),
      ),
    );

    final result = await useCase(
      PerformTopUpParams(
        user: user,
        beneficiary: beneficiary,
        amount: Aed.of(50),
        idempotencyKey: 'key-1',
      ),
    );

    expect(result, isA<ApiSuccess>());
    verify(
      () => repository.topUp(
        beneficiaryId: 'ben_1',
        amount: Aed.of(50),
        idempotencyKey: 'key-1',
      ),
    ).called(1);
  });

  test('refuses locally when a rule is broken', () async {
    final result = await useCase(
      PerformTopUpParams(
        user: buildUser(balanceAed: 20),
        beneficiary: buildBeneficiary(),
        amount: Aed.of(20),
        idempotencyKey: 'key-1',
      ),
    );

    expect(
      (result as ApiFailure).error.codeBE,
      TopUpErrorCodes.insufficientBalance,
    );
    verifyZeroInteractions(repository);
  });
}
