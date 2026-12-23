import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_local_data_source.dart';
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_remote_data_source.dart';
import 'package:uae_topup/features/beneficiaries/data/models/requests/add_beneficiary_request.dart';
import 'package:uae_topup/features/beneficiaries/data/models/responses/beneficiary_response.dart';
import 'package:uae_topup/features/beneficiaries/data/repositories/beneficiaries_repository_impl.dart';

import '../../../helpers/fakes.dart';

class _MockRemote extends Mock implements BeneficiariesRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late BeneficiariesLocalDataSource local;
  late BeneficiariesRepositoryImpl repository;

  final mom = BeneficiaryResponse(
    id: 'ben_1',
    nickname: 'Mom',
    phoneNumber: '+971501234567',
    isActive: true,
    monthlyTopUpAmount: 450,
  );

  ApiResult<T> ok<T>(T data) => ApiResult.success(BaseResponse(data: data));

  setUpAll(() {
    registerFallbackValue(
      const AddBeneficiaryRequest(nickname: '', phoneNumber: ''),
    );
  });

  setUp(() {
    remote = _MockRemote();
    local = BeneficiariesLocalDataSourceImpl(InMemoryCacheService());
    repository = BeneficiariesRepositoryImpl(remote, local);
  });

  test('returns fresh data and caches it', () async {
    when(() => remote.getBeneficiaries()).thenAnswer((_) async => ok([mom]));

    final result = await repository.getBeneficiaries();

    final success = result as ApiSuccess;
    expect(success.response.isFromCache, isFalse);
    expect(success.response.data.single.nickname, 'Mom');
    expect(local.getCachedBeneficiaries()!.single.id, 'ben_1');
  });

  test('offline: falls back to the cache, flagged as stale', () async {
    await local.cacheBeneficiaries([mom]);
    when(
      () => remote.getBeneficiaries(),
    ).thenAnswer((_) async => const ApiResult.failure(AppBaseError.network()));

    final result = await repository.getBeneficiaries();

    final success = result as ApiSuccess;
    expect(success.response.isFromCache, isTrue);
    expect(success.response.data.single.monthlyTopUpAmount, Aed.of(450));
  });

  test('offline with an empty cache: returns the network error', () async {
    when(
      () => remote.getBeneficiaries(),
    ).thenAnswer((_) async => const ApiResult.failure(AppBaseError.network()));

    final result = await repository.getBeneficiaries();

    expect((result as ApiFailure).error.type, AppErrorType.network);
  });

  test('server errors are not hidden behind the cache', () async {
    await local.cacheBeneficiaries([mom]);
    when(
      () => remote.getBeneficiaries(),
    ).thenAnswer(
      (_) async => const ApiResult.failure(AppBaseError.unknown(500)),
    );

    expect(await repository.getBeneficiaries(), isA<ApiFailure>());
  });

  test('add and remove keep the offline cache in sync', () async {
    await local.cacheBeneficiaries([mom]);
    final sara = BeneficiaryResponse(
      id: 'ben_2',
      nickname: 'Sara',
      phoneNumber: '+971522223344',
      isActive: true,
    );
    when(() => remote.addBeneficiary(any())).thenAnswer((_) async => ok(sara));
    when(() => remote.removeBeneficiary('ben_1')).thenAnswer(
      (_) async => ok(
        BeneficiaryResponse(
          id: 'ben_1',
          nickname: 'Mom',
          phoneNumber: '+971501234567',
          isActive: false,
        ),
      ),
    );

    await repository.addBeneficiary(
      nickname: 'Sara',
      phoneNumber: '+971522223344',
    );
    expect(local.getCachedBeneficiaries()!.map((b) => b.id), [
      'ben_1',
      'ben_2',
    ]);

    await repository.removeBeneficiary('ben_1');
    expect(local.getCachedBeneficiaries()!.map((b) => b.id), ['ben_2']);
  });
}
