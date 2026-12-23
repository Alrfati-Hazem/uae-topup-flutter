import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/beneficiary.dart';
import '../repositories/beneficiaries_repository.dart';

@lazySingleton
class GetBeneficiariesUseCase {
  final BeneficiariesRepository _beneficiariesRepository;

  GetBeneficiariesUseCase(this._beneficiariesRepository);

  Future<ApiResult<List<Beneficiary>>> call() =>
      _beneficiariesRepository.getBeneficiaries();
}
