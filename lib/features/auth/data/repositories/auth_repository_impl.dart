import 'package:injectable/injectable.dart';

import '../../../../core/entities/app_base_error.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/services/auth_session.dart';
import '../../../../core/services/local_cache_service.dart';
import '../../../account/data/datasources/account_local_data_source.dart';
import '../../../account/data/models/responses/user_response.dart';
import '../../../account/domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/requests/sign_in_request.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AccountLocalDataSource _accountLocalDataSource;
  final LocalCacheService _cache;
  final AuthSession _session;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._accountLocalDataSource,
    this._cache,
    this._session,
  );

  @override
  Future<ApiResult<User>> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    final result = await _remoteDataSource.signIn(
      SignInRequest(phoneNumber: phoneNumber, password: password),
    );
    switch (result) {
      case ApiFailure(:final error):
        return ApiResult.failure(error);
      case ApiSuccess(:final response):
        final token = response.data.accessToken;
        final user = response.data.user;
        if (token == null || token.isEmpty || user == null) {
          return const ApiResult.failure(AppBaseError.unknown());
        }
        await _cache.clear();
        await _accountLocalDataSource.cacheUser(user);
        await _session.start(token);
        return ApiResult.success(BaseResponse(data: user.toEntity()));
    }
  }

  @override
  Future<void> signOut() async {
    await _session.end();
    await _cache.clear();
  }
}
