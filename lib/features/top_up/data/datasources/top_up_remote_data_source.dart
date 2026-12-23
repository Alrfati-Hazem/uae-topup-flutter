import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/clients/top_up_client.dart';
import '../models/requests/top_up_request.dart';
import '../models/responses/top_up_options_response.dart';
import '../models/responses/top_up_receipt_response.dart';
import '../models/responses/transaction_response.dart';

abstract class TopUpRemoteDataSource {
  Future<ApiResult<TopUpOptionsResponse>> getTopUpOptions();

  Future<ApiResult<TopUpReceiptResponse>> topUp(
    TopUpRequest request, {
    required String idempotencyKey,
  });

  Future<ApiResult<List<TransactionResponse>>> getTransactions({
    required int page,
    required int limit,
  });
}

@LazySingleton(as: TopUpRemoteDataSource)
class TopUpRemoteDataSourceImpl implements TopUpRemoteDataSource {
  final TopUpClient _topUpClient;

  TopUpRemoteDataSourceImpl(this._topUpClient);

  @override
  Future<ApiResult<TopUpOptionsResponse>> getTopUpOptions() =>
      apiHandler(_topUpClient.getTopUpOptions);

  @override
  Future<ApiResult<TopUpReceiptResponse>> topUp(
    TopUpRequest request, {
    required String idempotencyKey,
  }) => apiHandler(() => _topUpClient.topUp(idempotencyKey, request));

  @override
  Future<ApiResult<List<TransactionResponse>>> getTransactions({
    required int page,
    required int limit,
  }) => apiHandler(() => _topUpClient.getTransactions(page, limit));
}
