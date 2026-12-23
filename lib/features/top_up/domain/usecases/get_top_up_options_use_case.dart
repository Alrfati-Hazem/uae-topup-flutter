import 'package:injectable/injectable.dart';

import '../../../../core/entities/money.dart';
import '../../../../core/network/api_result.dart';
import '../repositories/top_up_repository.dart';

@lazySingleton
class GetTopUpOptionsUseCase {
  final TopUpRepository _topUpRepository;

  GetTopUpOptionsUseCase(this._topUpRepository);

  Future<ApiResult<List<Money>>> call() => _topUpRepository.getTopUpOptions();
}
