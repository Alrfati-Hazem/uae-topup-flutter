import 'package:injectable/injectable.dart';

import '../../../../core/entities/app_error_resolver.dart';
import '../../../../core/entities/money.dart';
import '../../../../core/network/api_result.dart';
import '../../../account/domain/entities/user.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../entities/top_up_receipt.dart';
import '../policies/top_up_policy.dart';
import '../repositories/top_up_repository.dart';

class PerformTopUpParams {
  final User user;
  final Beneficiary beneficiary;
  final Money amount;
  final String idempotencyKey;

  const PerformTopUpParams({
    required this.user,
    required this.beneficiary,
    required this.amount,
    required this.idempotencyKey,
  });
}

@lazySingleton
class PerformTopUpUseCase {
  final TopUpRepository _topUpRepository;
  final TopUpPolicy _topUpPolicy;

  PerformTopUpUseCase(this._topUpRepository, this._topUpPolicy);

  Future<ApiResult<TopUpReceipt>> call(PerformTopUpParams params) async {
    final quote = _topUpPolicy.quote(
      user: params.user,
      beneficiary: params.beneficiary,
      amount: params.amount,
    );

    final violation = quote.primaryViolation;
    if (violation != null) {
      return ApiResult.failure(
        AppErrorResolver.resolve(
          statusCode: null,
          codeBE: violation.errorCode,
        ),
      );
    }

    return _topUpRepository.topUp(
      beneficiaryId: params.beneficiary.id,
      amount: params.amount,
      idempotencyKey: params.idempotencyKey,
    );
  }
}
