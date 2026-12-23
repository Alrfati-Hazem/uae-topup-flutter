// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:uae_topup/core/bloc/connectivity/connectivity_cubit.dart'
    as _i1012;
import 'package:uae_topup/core/bloc/theme/theme_cubit.dart' as _i621;
import 'package:uae_topup/core/config/app_config.dart' as _i1000;
import 'package:uae_topup/core/di/app_service_model.dart' as _i426;
import 'package:uae_topup/core/network/clients/top_up_client.dart' as _i982;
import 'package:uae_topup/core/network/mock/fake_top_up_server.dart' as _i287;
import 'package:uae_topup/core/network/mock/mock_api_interceptor.dart' as _i717;
import 'package:uae_topup/core/network/mock/mock_backend_module.dart' as _i891;
import 'package:uae_topup/core/network/mock/network_simulator.dart' as _i530;
import 'package:uae_topup/core/routes/app_router.dart' as _i866;
import 'package:uae_topup/core/services/auth_session.dart' as _i145;
import 'package:uae_topup/core/services/connectivity_service.dart' as _i894;
import 'package:uae_topup/core/services/error_handler_service.dart' as _i767;
import 'package:uae_topup/core/services/local_cache_service.dart' as _i777;
import 'package:uae_topup/features/account/data/datasources/account_local_data_source.dart'
    as _i648;
import 'package:uae_topup/features/account/data/datasources/account_remote_data_source.dart'
    as _i571;
import 'package:uae_topup/features/account/data/repositories/account_repository_impl.dart'
    as _i739;
import 'package:uae_topup/features/account/domain/repositories/account_repository.dart'
    as _i805;
import 'package:uae_topup/features/account/domain/usecases/get_user_use_case.dart'
    as _i123;
import 'package:uae_topup/features/account/presentation/bloc/user/user_cubit.dart'
    as _i183;
import 'package:uae_topup/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i528;
import 'package:uae_topup/features/auth/data/repositories/auth_repository_impl.dart'
    as _i705;
import 'package:uae_topup/features/auth/domain/repositories/auth_repository.dart'
    as _i1013;
import 'package:uae_topup/features/auth/domain/usecases/sign_in_use_case.dart'
    as _i604;
import 'package:uae_topup/features/auth/domain/usecases/sign_out_use_case.dart'
    as _i642;
import 'package:uae_topup/features/auth/presentation/bloc/auth/auth_cubit.dart'
    as _i872;
import 'package:uae_topup/features/auth/presentation/bloc/sign_in/sign_in_cubit.dart'
    as _i689;
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_local_data_source.dart'
    as _i827;
import 'package:uae_topup/features/beneficiaries/data/datasources/beneficiaries_remote_data_source.dart'
    as _i486;
import 'package:uae_topup/features/beneficiaries/data/repositories/beneficiaries_repository_impl.dart'
    as _i285;
import 'package:uae_topup/features/beneficiaries/domain/repositories/beneficiaries_repository.dart'
    as _i900;
import 'package:uae_topup/features/beneficiaries/domain/usecases/add_beneficiary_use_case.dart'
    as _i107;
import 'package:uae_topup/features/beneficiaries/domain/usecases/get_beneficiaries_use_case.dart'
    as _i297;
import 'package:uae_topup/features/beneficiaries/domain/usecases/remove_beneficiary_use_case.dart'
    as _i135;
import 'package:uae_topup/features/beneficiaries/presentation/bloc/add_beneficiary/add_beneficiary_cubit.dart'
    as _i860;
import 'package:uae_topup/features/beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart'
    as _i560;
import 'package:uae_topup/features/top_up/data/datasources/top_up_local_data_source.dart'
    as _i1042;
import 'package:uae_topup/features/top_up/data/datasources/top_up_remote_data_source.dart'
    as _i433;
import 'package:uae_topup/features/top_up/data/repositories/top_up_repository_impl.dart'
    as _i111;
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart'
    as _i13;
import 'package:uae_topup/features/top_up/domain/repositories/top_up_repository.dart'
    as _i230;
import 'package:uae_topup/features/top_up/domain/usecases/get_top_up_options_use_case.dart'
    as _i279;
import 'package:uae_topup/features/top_up/domain/usecases/get_transactions_use_case.dart'
    as _i200;
import 'package:uae_topup/features/top_up/domain/usecases/perform_top_up_use_case.dart'
    as _i512;
import 'package:uae_topup/features/top_up/presentation/bloc/top_up/top_up_cubit.dart'
    as _i754;
import 'package:uae_topup/features/top_up/presentation/bloc/transactions/transactions_cubit.dart'
    as _i555;
import 'package:uuid/uuid.dart' as _i706;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appServiceModel = _$AppServiceModel();
    final mockBackendModule = _$MockBackendModule();
    await gh.factoryAsync<_i460.SharedPreferencesWithCache>(
      () => appServiceModel.sharedPreferences,
      preResolve: true,
    );
    await gh.singletonAsync<_i1000.AppConfig>(
      () => appServiceModel.appConfig,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => appServiceModel.secureStorage,
    );
    gh.lazySingleton<_i161.InternetConnection>(
      () => appServiceModel.internetConnection,
    );
    gh.lazySingleton<_i706.Uuid>(() => appServiceModel.uuid);
    gh.lazySingleton<_i287.FakeTopUpServer>(
      () => mockBackendModule.fakeTopUpServer,
    );
    gh.lazySingleton<_i530.NetworkSimulator>(
      () => mockBackendModule.networkSimulator,
    );
    gh.lazySingleton<_i767.ErrorHandlerService>(
      () => _i767.ErrorHandlerService(),
    );
    gh.lazySingleton<_i13.TopUpPolicy>(() => const _i13.TopUpPolicy());
    gh.lazySingleton<_i145.SessionStorage>(
      () => _i145.SecureSessionStorage(gh<_i558.FlutterSecureStorage>()),
    );
    await gh.singletonAsync<_i145.AuthSession>(
      () => appServiceModel.authSession(gh<_i145.SessionStorage>()),
      preResolve: true,
    );
    gh.lazySingleton<_i866.AppRouter>(
      () => appServiceModel.appRouter(gh<_i145.AuthSession>()),
    );
    gh.lazySingleton<_i777.LocalCacheService>(
      () => _i777.SharedPreferencesCacheService(
        gh<_i460.SharedPreferencesWithCache>(),
      ),
    );
    gh.lazySingleton<_i717.MockApiInterceptor>(
      () => mockBackendModule.mockApiInterceptor(
        gh<_i287.FakeTopUpServer>(),
        gh<_i530.NetworkSimulator>(),
      ),
    );
    gh.factory<_i621.ThemeCubit>(
      () => _i621.ThemeCubit(gh<_i460.SharedPreferencesWithCache>()),
    );
    gh.lazySingleton<_i894.ConnectivityService>(
      () => _i894.ConnectivityServiceImpl(
        gh<_i161.InternetConnection>(),
        gh<_i530.NetworkSimulator>(),
        gh<_i1000.AppConfig>(),
      ),
    );
    gh.lazySingleton<_i648.AccountLocalDataSource>(
      () => _i648.AccountLocalDataSourceImpl(gh<_i777.LocalCacheService>()),
    );
    gh.lazySingleton<_i1042.TopUpLocalDataSource>(
      () => _i1042.TopUpLocalDataSourceImpl(gh<_i777.LocalCacheService>()),
    );
    gh.lazySingleton<_i827.BeneficiariesLocalDataSource>(
      () =>
          _i827.BeneficiariesLocalDataSourceImpl(gh<_i777.LocalCacheService>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => appServiceModel.dio(
        gh<_i1000.AppConfig>(),
        gh<_i717.MockApiInterceptor>(),
        gh<_i145.AuthSession>(),
      ),
    );
    gh.factory<_i1012.ConnectivityCubit>(
      () => _i1012.ConnectivityCubit(gh<_i894.ConnectivityService>()),
    );
    gh.lazySingleton<_i982.TopUpClient>(
      () => appServiceModel.topUpClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i528.AuthRemoteDataSource>(
      () => _i528.AuthRemoteDataSourceImpl(gh<_i982.TopUpClient>()),
    );
    gh.lazySingleton<_i486.BeneficiariesRemoteDataSource>(
      () => _i486.BeneficiariesRemoteDataSourceImpl(gh<_i982.TopUpClient>()),
    );
    gh.lazySingleton<_i433.TopUpRemoteDataSource>(
      () => _i433.TopUpRemoteDataSourceImpl(gh<_i982.TopUpClient>()),
    );
    gh.lazySingleton<_i900.BeneficiariesRepository>(
      () => _i285.BeneficiariesRepositoryImpl(
        gh<_i486.BeneficiariesRemoteDataSource>(),
        gh<_i827.BeneficiariesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1013.AuthRepository>(
      () => _i705.AuthRepositoryImpl(
        gh<_i528.AuthRemoteDataSource>(),
        gh<_i648.AccountLocalDataSource>(),
        gh<_i777.LocalCacheService>(),
        gh<_i145.AuthSession>(),
      ),
    );
    gh.lazySingleton<_i230.TopUpRepository>(
      () => _i111.TopUpRepositoryImpl(
        gh<_i433.TopUpRemoteDataSource>(),
        gh<_i1042.TopUpLocalDataSource>(),
        gh<_i648.AccountLocalDataSource>(),
        gh<_i827.BeneficiariesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i571.AccountRemoteDataSource>(
      () => _i571.AccountRemoteDataSourceImpl(gh<_i982.TopUpClient>()),
    );
    gh.lazySingleton<_i604.SignInUseCase>(
      () => _i604.SignInUseCase(gh<_i1013.AuthRepository>()),
    );
    gh.lazySingleton<_i642.SignOutUseCase>(
      () => _i642.SignOutUseCase(gh<_i1013.AuthRepository>()),
    );
    gh.factory<_i689.SignInCubit>(
      () => _i689.SignInCubit(gh<_i604.SignInUseCase>()),
    );
    gh.lazySingleton<_i512.PerformTopUpUseCase>(
      () => _i512.PerformTopUpUseCase(
        gh<_i230.TopUpRepository>(),
        gh<_i13.TopUpPolicy>(),
      ),
    );
    gh.lazySingleton<_i805.AccountRepository>(
      () => _i739.AccountRepositoryImpl(
        gh<_i571.AccountRemoteDataSource>(),
        gh<_i648.AccountLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i279.GetTopUpOptionsUseCase>(
      () => _i279.GetTopUpOptionsUseCase(gh<_i230.TopUpRepository>()),
    );
    gh.lazySingleton<_i200.GetTransactionsUseCase>(
      () => _i200.GetTransactionsUseCase(gh<_i230.TopUpRepository>()),
    );
    gh.lazySingleton<_i107.AddBeneficiaryUseCase>(
      () => _i107.AddBeneficiaryUseCase(gh<_i900.BeneficiariesRepository>()),
    );
    gh.lazySingleton<_i297.GetBeneficiariesUseCase>(
      () => _i297.GetBeneficiariesUseCase(gh<_i900.BeneficiariesRepository>()),
    );
    gh.lazySingleton<_i135.RemoveBeneficiaryUseCase>(
      () => _i135.RemoveBeneficiaryUseCase(gh<_i900.BeneficiariesRepository>()),
    );
    gh.factory<_i560.BeneficiariesCubit>(
      () => _i560.BeneficiariesCubit(
        gh<_i297.GetBeneficiariesUseCase>(),
        gh<_i135.RemoveBeneficiaryUseCase>(),
      ),
    );
    gh.factory<_i872.AuthCubit>(
      () =>
          _i872.AuthCubit(gh<_i145.AuthSession>(), gh<_i642.SignOutUseCase>()),
    );
    gh.factory<_i555.TransactionsCubit>(
      () => _i555.TransactionsCubit(gh<_i200.GetTransactionsUseCase>()),
    );
    gh.factory<_i860.AddBeneficiaryCubit>(
      () => _i860.AddBeneficiaryCubit(gh<_i107.AddBeneficiaryUseCase>()),
    );
    gh.lazySingleton<_i123.GetUserUseCase>(
      () => _i123.GetUserUseCase(gh<_i805.AccountRepository>()),
    );
    gh.factory<_i754.TopUpCubit>(
      () => _i754.TopUpCubit(
        gh<_i279.GetTopUpOptionsUseCase>(),
        gh<_i512.PerformTopUpUseCase>(),
        gh<_i13.TopUpPolicy>(),
        gh<_i706.Uuid>(),
      ),
    );
    gh.factory<_i183.UserCubit>(
      () => _i183.UserCubit(gh<_i123.GetUserUseCase>()),
    );
    return this;
  }
}

class _$AppServiceModel extends _i426.AppServiceModel {}

class _$MockBackendModule extends _i891.MockBackendModule {}
