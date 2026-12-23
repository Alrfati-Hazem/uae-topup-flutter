import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/extensions/api_result.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/core/network/clients/dio_client.dart';
import 'package:uae_topup/core/network/clients/top_up_client.dart';
import 'package:uae_topup/core/network/interceptors/auth_interceptor.dart';
import 'package:uae_topup/core/network/mock/fake_top_up_server.dart';
import 'package:uae_topup/core/network/mock/mock_api_interceptor.dart';
import 'package:uae_topup/core/network/mock/network_simulator.dart';
import 'package:uae_topup/core/services/auth_session.dart';
import 'package:uae_topup/features/account/data/datasources/account_local_data_source.dart';
import 'package:uae_topup/features/account/data/datasources/account_remote_data_source.dart';
import 'package:uae_topup/features/account/data/repositories/account_repository_impl.dart';
import 'package:uae_topup/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:uae_topup/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_local_data_source.dart';
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_remote_data_source.dart';
import 'package:uae_topup/features/beneficiaries/data/repositories/beneficiaries_repository_impl.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/add_beneficiary_use_case.dart';
import 'package:uae_topup/features/top_up/data/datasources/top_up_local_data_source.dart';
import 'package:uae_topup/features/top_up/data/datasources/top_up_remote_data_source.dart';
import 'package:uae_topup/features/top_up/data/repositories/top_up_repository_impl.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/domain/usecases/perform_top_up_use_case.dart';

import '../helpers/fakes.dart';

void main() {
  late FakeTopUpServer server;
  late NetworkSimulator simulator;
  late AccountRepositoryImpl accountRepository;
  late BeneficiariesRepositoryImpl beneficiariesRepository;
  late TopUpRepositoryImpl topUpRepository;
  late PerformTopUpUseCase performTopUp;
  late AddBeneficiaryUseCase addBeneficiary;
  late AuthSession session;
  late AuthRepositoryImpl authRepository;
  late InMemoryCacheService cache;
  var keyCounter = 0;

  setUp(() async {
    server = FakeTopUpServer(clock: () => DateTime(2026, 12, 15, 12));
    simulator = NetworkSimulator(latency: Duration.zero);
    session = AuthSession(InMemorySessionStorage());
    final dio = DioClient.createDio(
      authInterceptor: AuthInterceptor(session),
      mockApiInterceptor: MockApiInterceptor(server, simulator),
      enableLogging: false,
    );
    final client = TopUpClient(dio);
    cache = InMemoryCacheService();
    final accountLocal = AccountLocalDataSourceImpl(cache);
    final beneficiariesLocal = BeneficiariesLocalDataSourceImpl(cache);
    authRepository = AuthRepositoryImpl(
      AuthRemoteDataSourceImpl(client),
      accountLocal,
      cache,
      session,
    );

    accountRepository = AccountRepositoryImpl(
      AccountRemoteDataSourceImpl(client),
      accountLocal,
    );
    beneficiariesRepository = BeneficiariesRepositoryImpl(
      BeneficiariesRemoteDataSourceImpl(client),
      beneficiariesLocal,
    );
    topUpRepository = TopUpRepositoryImpl(
      TopUpRemoteDataSourceImpl(client),
      TopUpLocalDataSourceImpl(cache),
      accountLocal,
      beneficiariesLocal,
    );
    performTopUp = PerformTopUpUseCase(topUpRepository, const TopUpPolicy());
    addBeneficiary = AddBeneficiaryUseCase(beneficiariesRepository);

    await authRepository.signIn(
      phoneNumber: FakeTopUpServer.unverifiedDemoPhone,
      password: FakeTopUpServer.demoPassword,
    );
  });

  Future<(dynamic, dynamic)> loadUserAndMom() async {
    final user = (await accountRepository.getUser()).dataOrNull!;
    final beneficiaries =
        (await beneficiariesRepository.getBeneficiaries()).dataOrNull!;
    return (user, beneficiaries.firstWhere((b) => b.nickname == 'Mom'));
  }

  test('top-up debits amount + fee and updates monthly usage', () async {
    final (user, mom) = await loadUserAndMom();
    expect(user.balance, Aed.fromNum(1250.5));
    expect(mom.monthlyTopUpAmount, Aed.of(450));

    final result = await performTopUp(
      PerformTopUpParams(
        user: user,
        beneficiary: mom,
        amount: Aed.of(50),
        idempotencyKey: 'k${keyCounter++}',
      ),
    );

    final receipt = result.dataOrNull!;
    expect(receipt.transaction.total, Aed.of(53));
    expect(receipt.user.balance, Aed.fromNum(1250.5 - 53));
    expect(receipt.beneficiary.monthlyTopUpAmount, Aed.of(500));
    expect(
      receipt.user.monthlyTopUpTotal,
      user.monthlyTopUpTotal + Aed.of(50),
    );
  });

  test(
    'a top-up over the limit is refused by the app and the backend',
    () async {
      final (user, mom) = await loadUserAndMom();

      final local = await performTopUp(
        PerformTopUpParams(
          user: user,
          beneficiary: mom,
          amount: Aed.of(75),
          idempotencyKey: 'k${keyCounter++}',
        ),
      );
      expect(
        (local as ApiFailure).error.codeBE,
        TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
      );

      final remote = await topUpRepository.topUp(
        beneficiaryId: mom.id,
        amount: Aed.of(75),
        idempotencyKey: 'k${keyCounter++}',
      );
      final error = (remote as ApiFailure).error;
      expect(error.codeBE, TopUpErrorCodes.beneficiaryMonthlyLimitExceeded);
      expect(error.type, AppErrorType.validation);
      expect(error.statusCode, 422);
    },
  );

  test('offline: reads come from cache, writes fail clearly', () async {
    await loadUserAndMom();
    simulator.isOffline = true;

    final user = await accountRepository.getUser();
    final beneficiaries = await beneficiariesRepository.getBeneficiaries();
    expect((user as ApiSuccess).response.isFromCache, isTrue);
    expect((beneficiaries as ApiSuccess).response.isFromCache, isTrue);

    final added = await addBeneficiary(
      const AddBeneficiaryParams(
        nickname: 'New',
        phoneNumber: '0507654321',
        existingBeneficiaries: [],
      ),
    );
    expect((added as ApiFailure).error.type, AppErrorType.network);
  });

  test('options fall back to the documented defaults when offline', () async {
    simulator.isOffline = true;
    final options = await topUpRepository.getTopUpOptions();
    final success = options as ApiSuccess<List<Money>>;
    expect(success.response.isFromCache, isTrue);
    expect(success.response.data.map((m) => m.aed), [
      5,
      10,
      20,
      30,
      50,
      75,
      100,
    ]);
  });

  test('persistent 503s surface as a friendly server error', () async {
    simulator.failureRate = 1;
    final result = await accountRepository.getUser();
    final error = (result as ApiFailure).error;
    expect(error.type, AppErrorType.server);
    expect(error.codeBE, TopUpErrorCodes.serviceUnavailable);
  });

  test('transactions paginate across the full history', () async {
    final first = await topUpRepository.getTransactions(page: 1, limit: 20);
    final second = await topUpRepository.getTransactions(page: 2, limit: 20);
    final firstIds = first.dataOrNull!.map((t) => t.id).toSet();
    final secondIds = second.dataOrNull!.map((t) => t.id).toSet();

    expect(firstIds, hasLength(20));
    expect(secondIds, hasLength(20));
    expect(firstIds.intersection(secondIds), isEmpty);
    expect((first as ApiSuccess).response.meta?.totalCount, greaterThan(100));
  });

  group('sign in', () {
    test('a wrong password is refused and no session starts', () async {
      await authRepository.signOut();

      final result = await authRepository.signIn(
        phoneNumber: FakeTopUpServer.verifiedDemoPhone,
        password: 'wrong',
      );

      final error = (result as ApiFailure).error;
      expect(error.codeBE, TopUpErrorCodes.invalidCredentials);
      expect(error.statusCode, 401);
      expect(session.isSignedIn, isFalse);
    });

    test('the verified user gets AED 1,000 per beneficiary', () async {
      await authRepository.signOut();
      final signedIn = await authRepository.signIn(
        phoneNumber: FakeTopUpServer.verifiedDemoPhone,
        password: FakeTopUpServer.demoPassword,
      );
      expect(signedIn.dataOrNull?.isVerified, isTrue);

      final user = (await accountRepository.getUser()).dataOrNull!;
      final dad = (await beneficiariesRepository.getBeneficiaries()).dataOrNull!
          .firstWhere((b) => b.nickname == 'Dad');
      final result = await performTopUp(
        PerformTopUpParams(
          user: user,
          beneficiary: dad,
          amount: Aed.of(100),
          idempotencyKey: 'k${keyCounter++}',
        ),
      );

      expect(user.name, 'Yazan Khalid');
      expect(dad.monthlyTopUpAmount, Aed.of(900));
      expect(
        result.dataOrNull?.beneficiary.monthlyTopUpAmount,
        Aed.of(1000),
      );
    });

    test('signing out clears the cached data of the last user', () async {
      await loadUserAndMom();
      expect(cache.store, isNotEmpty);

      await authRepository.signOut();

      expect(session.isSignedIn, isFalse);
      expect(cache.store, isEmpty);
    });

    test('a token the backend rejects ends the session', () async {
      final expired = expectLater(session.expired, emits(null));
      await session.start('mock-token.usr_404.1');

      final result = await accountRepository.getUser();

      expect((result as ApiFailure).error.codeBE, TopUpErrorCodes.unauthorized);
      await expired;
    });
  });
}
