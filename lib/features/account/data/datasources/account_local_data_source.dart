import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/local_cache_service.dart';
import '../models/responses/user_response.dart';

abstract class AccountLocalDataSource {
  UserResponse? getCachedUser();

  Future<void> cacheUser(UserResponse user);
}

@LazySingleton(as: AccountLocalDataSource)
class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  final LocalCacheService _cache;

  AccountLocalDataSourceImpl(this._cache);

  @override
  UserResponse? getCachedUser() {
    final json = _cache.readJson(CacheKeys.user);
    return json is Map<String, dynamic> ? UserResponse.fromJson(json) : null;
  }

  @override
  Future<void> cacheUser(UserResponse user) =>
      _cache.writeJson(CacheKeys.user, user.toJson());
}
