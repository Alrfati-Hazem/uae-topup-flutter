import '../../../../core/entities/money.dart';
import '../../../../core/network/api_result.dart';
import '../entities/top_up_receipt.dart';
import '../entities/top_up_transaction.dart';

abstract class TopUpRepository {
  Future<ApiResult<List<Money>>> getTopUpOptions();

  Future<ApiResult<TopUpReceipt>> topUp({
    required String beneficiaryId,
    required Money amount,
    required String idempotencyKey,
  });

  Future<ApiResult<List<TopUpTransaction>>> getTransactions({
    required int page,
    required int limit,
  });
}
