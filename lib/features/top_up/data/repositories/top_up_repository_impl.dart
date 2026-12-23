import 'package:injectable/injectable.dart';

import '../../../../core/entities/money.dart';
import '../../../../core/extensions/api_result.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/cache_fallback.dart';
import '../../../account/data/datasources/account_local_data_source.dart';
import '../../../beneficiaries/data/datasources/beneficiaries_local_data_source.dart';
import '../../domain/entities/top_up_receipt.dart';
import '../../domain/entities/top_up_transaction.dart';
import '../../domain/policies/top_up_rules.dart';
import '../../domain/repositories/top_up_repository.dart';
import '../datasources/top_up_local_data_source.dart';
import '../datasources/top_up_remote_data_source.dart';
import '../models/requests/top_up_request.dart';
import '../models/responses/top_up_options_response.dart';
import '../models/responses/top_up_receipt_response.dart';
import '../models/responses/transaction_response.dart';

@LazySingleton(as: TopUpRepository)
class TopUpRepositoryImpl implements TopUpRepository {
  final TopUpRemoteDataSource _remoteDataSource;
  final TopUpLocalDataSource _localDataSource;
  final AccountLocalDataSource _accountLocalDataSource;
  final BeneficiariesLocalDataSource _beneficiariesLocalDataSource;

  TopUpRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._accountLocalDataSource,
    this._beneficiariesLocalDataSource,
  );

  @override
  Future<ApiResult<List<Money>>> getTopUpOptions() async {
    final result = await fetchWithCacheFallback(
      fetch: _remoteDataSource.getTopUpOptions,
      save: _localDataSource.cacheTopUpOptions,
      readCache: _localDataSource.getCachedTopUpOptions,
    );

    if (result case ApiFailure(:final error) when error.isConnectivityIssue) {
      return ApiResult.success(
        BaseResponse(data: TopUpRules.defaultOptions, isFromCache: true),
      );
    }
    return result.mapData((response) => response.toEntity());
  }

  @override
  Future<ApiResult<TopUpReceipt>> topUp({
    required String beneficiaryId,
    required Money amount,
    required String idempotencyKey,
  }) async {
    final result = await _remoteDataSource.topUp(
      TopUpRequest(beneficiaryId: beneficiaryId, amount: amount.aed),
      idempotencyKey: idempotencyKey,
    );
    await _updateCaches(result.dataOrNull);
    return result.mapData((response) => response.toEntity());
  }

  @override
  Future<ApiResult<List<TopUpTransaction>>> getTransactions({
    required int page,
    required int limit,
  }) async {
    Future<ApiResult<List<TransactionResponse>>> fetch() =>
        _remoteDataSource.getTransactions(page: page, limit: limit);

    final result = page == 1
        ? await fetchWithCacheFallback(
            fetch: fetch,
            save: _localDataSource.cacheRecentTransactions,
            readCache: _localDataSource.getCachedRecentTransactions,
          )
        : await fetch();
    return result.mapList((response) => response.toEntity());
  }

  Future<void> _updateCaches(TopUpReceiptResponse? receipt) async {
    if (receipt == null) return;
    try {
      final user = receipt.user;
      final beneficiary = receipt.beneficiary;
      if (user != null) await _accountLocalDataSource.cacheUser(user);
      if (beneficiary != null) {
        await _beneficiariesLocalDataSource.upsertBeneficiary(beneficiary);
      }
    } catch (_) {}
  }
}
