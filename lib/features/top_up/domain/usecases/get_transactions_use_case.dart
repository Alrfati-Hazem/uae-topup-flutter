import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/top_up_transaction.dart';
import '../repositories/top_up_repository.dart';

@lazySingleton
class GetTransactionsUseCase {
  final TopUpRepository _topUpRepository;

  GetTransactionsUseCase(this._topUpRepository);

  Future<ApiResult<List<TopUpTransaction>>> call({
    required int page,
    required int limit,
  }) => _topUpRepository.getTransactions(page: page, limit: limit);
}
