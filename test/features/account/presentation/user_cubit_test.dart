import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/models/base_status.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/account/domain/entities/user.dart';
import 'package:uae_topup/features/account/domain/usecases/get_user_use_case.dart';
import 'package:uae_topup/features/account/presentation/bloc/user/user_cubit.dart';

import '../../../helpers/cubit_test_helpers.dart';
import '../../../helpers/fixtures.dart';

class _MockGetUser extends Mock implements GetUserUseCase {}

void main() {
  late _MockGetUser getUser;
  late UserCubit cubit;

  setUp(() {
    getUser = _MockGetUser();
    cubit = UserCubit(getUser);
  });

  tearDown(() => cubit.close());

  test('load emits loading then the user', () async {
    final user = buildUser();
    when(
      () => getUser(),
    ).thenAnswer((_) async => ApiResult.success(BaseResponse(data: user)));

    await expectEmits(cubit, cubit.load, [
      const UserState(status: BaseStatus.loading()),
      UserState(status: const BaseStatus.success(), user: user),
    ]);
  });

  test('ignores a response that started before reset', () async {
    final stale = Completer<ApiResult<User>>();
    final previousUser = buildUser(balanceAed: 1);
    final nextUser = buildUser(balanceAed: 2);
    var calls = 0;
    when(() => getUser()).thenAnswer((_) {
      calls++;
      return calls == 1
          ? stale.future
          : Future.value(ApiResult.success(BaseResponse(data: nextUser)));
    });

    final firstLoad = cubit.load();
    cubit.reset();
    await cubit.load();
    stale.complete(ApiResult.success(BaseResponse(data: previousUser)));
    await firstLoad;

    expect(cubit.state.user, nextUser);
  });

  test('load failure is exposed with the error', () async {
    when(
      () => getUser(),
    ).thenAnswer((_) async => const ApiResult.failure(AppBaseError.network()));

    await cubit.load();

    expect(cubit.state.user, isNull);
    expect(cubit.state.status.errorOrNull, const AppBaseError.network());
  });

  test('applyTopUpReceipt updates balance without a request', () {
    final after = buildUser(balanceAed: 947, monthlyTotalAed: 50);
    cubit.applyTopUpReceipt(
      buildReceipt(user: after, beneficiary: buildBeneficiary()),
    );
    expect(cubit.state.user?.balance, Aed.of(947));
    verifyZeroInteractions(getUser);
  });
}
