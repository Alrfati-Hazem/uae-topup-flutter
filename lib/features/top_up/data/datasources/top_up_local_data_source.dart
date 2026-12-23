import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/local_cache_service.dart';
import '../models/responses/top_up_options_response.dart';
import '../models/responses/transaction_response.dart';

abstract class TopUpLocalDataSource {
  TopUpOptionsResponse? getCachedTopUpOptions();

  Future<void> cacheTopUpOptions(TopUpOptionsResponse options);

  List<TransactionResponse>? getCachedRecentTransactions();

  Future<void> cacheRecentTransactions(List<TransactionResponse> items);
}

@LazySingleton(as: TopUpLocalDataSource)
class TopUpLocalDataSourceImpl implements TopUpLocalDataSource {
  final LocalCacheService _cache;

  TopUpLocalDataSourceImpl(this._cache);

  @override
  TopUpOptionsResponse? getCachedTopUpOptions() {
    final json = _cache.readJson(CacheKeys.topUpOptions);
    return json is Map<String, dynamic>
        ? TopUpOptionsResponse.fromJson(json)
        : null;
  }

  @override
  Future<void> cacheTopUpOptions(TopUpOptionsResponse options) =>
      _cache.writeJson(CacheKeys.topUpOptions, options.toJson());

  @override
  List<TransactionResponse>? getCachedRecentTransactions() {
    final json = _cache.readJson(CacheKeys.transactionsFirstPage);
    if (json is! List) return null;
    return json
        .whereType<Map<String, dynamic>>()
        .map(TransactionResponse.fromJson)
        .toList();
  }

  @override
  Future<void> cacheRecentTransactions(List<TransactionResponse> items) =>
      _cache.writeJson(
        CacheKeys.transactionsFirstPage,
        items.map((item) => item.toJson()).toList(),
      );
}
