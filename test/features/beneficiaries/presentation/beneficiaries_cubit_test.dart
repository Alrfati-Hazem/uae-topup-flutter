import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/models/base_status.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/beneficiaries/domain/entities/beneficiary.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/get_beneficiaries_use_case.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/remove_beneficiary_use_case.dart';
import 'package:uae_topup/features/beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';

import '../../../helpers/cubit_test_helpers.dart';
import '../../../helpers/fixtures.dart';

class _MockGet extends Mock implements GetBeneficiariesUseCase {}

class _MockRemove extends Mock implements RemoveBeneficiaryUseCase {}

void main() {
  late _MockGet getBeneficiaries;
  late _MockRemove removeBeneficiary;
  late BeneficiariesCubit cubit;

  final mom = buildBeneficiary();
  final sara = buildBeneficiary(
    id: 'ben_2',
    nickname: 'Sara',
    phoneNumber: '+971522223344',
  );

  setUp(() {
    getBeneficiaries = _MockGet();
    removeBeneficiary = _MockRemove();
    cubit = BeneficiariesCubit(getBeneficiaries, removeBeneficiary);
  });

  tearDown(() => cubit.close());

  test('load ignores a response that started before reset', () async {
    final stale = Completer<ApiResult<List<Beneficiary>>>();
    var calls = 0;
    when(() => getBeneficiaries()).thenAnswer((_) {
      calls++;
      return calls == 1
          ? stale.future
          : Future.value(ApiResult.success(BaseResponse(data: [sara])));
    });

    final firstLoad = cubit.load();
    cubit.reset();
    await cubit.load();
    stale.complete(ApiResult.success(BaseResponse(data: [mom])));
    await firstLoad;

    expect(cubit.state.beneficiaries, [sara]);
  });

  test('load: loading then success', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: [mom, sara])),
    );

    await expectEmits(cubit, cubit.load, [
      const BeneficiariesState(status: BaseStatus.loading()),
      BeneficiariesState(
        status: const BaseStatus.success(),
        beneficiaries: [mom, sara],
      ),
    ]);
  });

  test('load: offline cache is flagged', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async =>
          ApiResult.success(BaseResponse(data: [mom], isFromCache: true)),
    );
    await cubit.load();
    expect(cubit.state.isFromCache, isTrue);
  });

  test('load failure keeps previously loaded beneficiaries', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: [mom])),
    );
    await cubit.load();
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.unknown(500)),
    );
    await cubit.load();

    expect(cubit.state.status.isFailure, isTrue);
    expect(cubit.state.beneficiaries, [mom]);
    expect(cubit.state.hasLoaded, isTrue);
  });

  test('canAddMore is false at 5 active beneficiaries', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: buildBeneficiaries(5))),
    );
    await cubit.load();
    expect(cubit.state.canAddMore, isFalse);
  });

  test('remove: shows progress, then drops the beneficiary', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: [mom, sara])),
    );
    await cubit.load();
    final removed = Beneficiary(
      id: mom.id,
      nickname: mom.nickname,
      phoneNumber: mom.phoneNumber,
      isActive: false,
      monthlyTopUpAmount: mom.monthlyTopUpAmount,
    );
    when(() => removeBeneficiary(mom.id)).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: removed)),
    );

    final loaded = cubit.state;
    await expectEmits(cubit, () => cubit.remove(mom.id), [
      loaded.copyWith(
        removingIds: {mom.id},
        removeStatus: const BaseStatus.loading(),
      ),
      loaded.copyWith(
        beneficiaries: [sara],
        removeStatus: BaseStatus.success(removed),
      ),
    ]);
  });

  test('remove failure keeps the beneficiary and reports the error', () async {
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: [mom])),
    );
    await cubit.load();
    when(() => removeBeneficiary(mom.id)).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.network()),
    );

    await cubit.remove(mom.id);

    expect(cubit.state.beneficiaries, [mom]);
    expect(cubit.state.removingIds, isEmpty);
    expect(cubit.state.removeStatus.errorOrNull?.type, AppErrorType.network);
  });

  test('upsert adds new, replaces existing, drops inactive', () {
    cubit
      ..upsert(mom)
      ..upsert(sara);
    expect(cubit.state.beneficiaries, [mom, sara]);

    final updatedMom = buildBeneficiary(monthlyAed: 100);
    cubit.upsert(updatedMom);
    expect(cubit.state.beneficiaries, [updatedMom, sara]);

    cubit.upsert(buildBeneficiary(id: 'ben_2', isActive: false));
    expect(cubit.state.beneficiaries, [updatedMom]);
  });
}
