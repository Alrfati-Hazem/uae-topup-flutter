import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/models/base_status.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_receipt.dart';
import 'package:uae_topup/features/top_up/domain/enums/top_up_violation.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_rules.dart';
import 'package:uae_topup/features/top_up/domain/usecases/get_top_up_options_use_case.dart';
import 'package:uae_topup/features/top_up/domain/usecases/perform_top_up_use_case.dart';
import 'package:uae_topup/features/top_up/presentation/bloc/top_up/top_up_cubit.dart';
import 'package:uuid/uuid.dart';

import '../../../helpers/fixtures.dart';

class _MockGetOptions extends Mock implements GetTopUpOptionsUseCase {}

class _MockPerformTopUp extends Mock implements PerformTopUpUseCase {}

class _MockUuid extends Mock implements Uuid {}

void main() {
  late _MockGetOptions getOptions;
  late _MockPerformTopUp performTopUp;
  late _MockUuid uuid;
  late TopUpCubit cubit;

  final user = buildUser(balanceAed: 1000);
  final mom = buildBeneficiary(monthlyAed: 450);

  setUpAll(() {
    registerFallbackValue(
      PerformTopUpParams(
        user: user,
        beneficiary: mom,
        amount: Aed.zero,
        idempotencyKey: '',
      ),
    );
  });

  setUp(() {
    getOptions = _MockGetOptions();
    performTopUp = _MockPerformTopUp();
    uuid = _MockUuid();
    var counter = 0;
    when(() => uuid.v4()).thenAnswer((_) => 'key-${++counter}');
    when(() => getOptions()).thenAnswer(
      (_) async => ApiResult.success(
        BaseResponse(data: TopUpRules.defaultOptions),
      ),
    );
    cubit = TopUpCubit(getOptions, performTopUp, const TopUpPolicy(), uuid);
  });

  tearDown(() => cubit.close());

  test('init loads options and evaluates each one', () async {
    await cubit.init(user: user, beneficiary: mom);

    final state = cubit.state;
    expect(state.optionsStatus, const BaseStatus<void>.success());
    expect(state.limits?.beneficiaryRemaining, Aed.of(50));
    final allowed = state.options.where((m) => state.quotes[m]!.isAllowed);
    expect(allowed.map((m) => m.aed), [5, 10, 20, 30, 50]);
    expect(
      state.quotes[Aed.of(75)]!.primaryViolation,
      TopUpViolation.beneficiaryMonthlyLimitExceeded,
    );
  });

  test('a disallowed amount cannot be selected', () async {
    await cubit.init(user: user, beneficiary: mom);
    cubit.selectAmount(Aed.of(100));
    expect(cubit.state.selectedAmount, isNull);
    expect(cubit.state.canSubmit, isFalse);
  });

  test('submit sends the selected amount and exposes the receipt', () async {
    final receipt = buildReceipt(user: user, beneficiary: mom);
    when(() => performTopUp(any())).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: receipt)),
    );
    await cubit.init(user: user, beneficiary: mom);
    cubit.selectAmount(Aed.of(50));

    await cubit.submit();

    final params =
        verify(() => performTopUp(captureAny())).captured.single
            as PerformTopUpParams;
    expect(params.amount, Aed.of(50));
    expect(params.idempotencyKey, 'key-1');
    expect(cubit.state.submitStatus, BaseStatus<TopUpReceipt>.success(receipt));
    expect(cubit.state.selectedAmount, isNull);
  });

  test('a retry after a failure reuses the same idempotency key', () async {
    when(() => performTopUp(any())).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.network()),
    );
    await cubit.init(user: user, beneficiary: mom);
    cubit.selectAmount(Aed.of(20));

    await cubit.submit();
    await cubit.submit();

    final keys = verify(
      () => performTopUp(captureAny()),
    ).captured.cast<PerformTopUpParams>().map((p) => p.idempotencyKey);
    expect(keys, ['key-1', 'key-1']);
    expect(cubit.state.submitStatus.isFailure, isTrue);
  });

  test('changing the amount starts a new operation (new key)', () async {
    when(() => performTopUp(any())).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.network()),
    );
    await cubit.init(user: user, beneficiary: mom);
    cubit.selectAmount(Aed.of(20));
    await cubit.submit();
    cubit.selectAmount(Aed.of(10));
    await cubit.submit();

    final keys = verify(
      () => performTopUp(captureAny()),
    ).captured.cast<PerformTopUpParams>().map((p) => p.idempotencyKey);
    expect(keys, ['key-1', 'key-2']);
  });

  test(
    'fresh user data re-evaluates options and drops a stale selection',
    () async {
      await cubit.init(user: user, beneficiary: mom);
      cubit.selectAmount(Aed.of(50));
      expect(cubit.state.canSubmit, isTrue);

      cubit.updateContext(user: user.copyWith(balance: Aed.of(20)));

      expect(cubit.state.selectedAmount, isNull);
      expect(
        cubit.state.quotes[Aed.of(50)]!.primaryViolation,
        TopUpViolation.insufficientBalance,
      );
    },
  );

  test('options failure is exposed for a retry', () async {
    when(() => getOptions()).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.unknown(500)),
    );
    await cubit.init(user: user, beneficiary: mom);
    expect(cubit.state.optionsStatus.isFailure, isTrue);
    expect(cubit.state.options, isEmpty);
  });
}
