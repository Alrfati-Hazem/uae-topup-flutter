import 'package:injectable/injectable.dart';

import '../../../../core/extensions/api_result.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/cache_fallback.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_data_source.dart';
import '../datasources/account_remote_data_source.dart';
import '../models/responses/user_response.dart';

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource _remoteDataSource;
  final AccountLocalDataSource _localDataSource;

  AccountRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<ApiResult<User>> getUser() async {
    final result = await fetchWithCacheFallback(
      fetch: _remoteDataSource.getUser,
      save: _localDataSource.cacheUser,
      readCache: _localDataSource.getCachedUser,
    );
    return result.mapData((response) => response.toEntity());
  }
}
