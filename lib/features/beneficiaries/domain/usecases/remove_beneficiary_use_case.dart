import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/beneficiary.dart';
import '../repositories/beneficiaries_repository.dart';

@lazySingleton
class RemoveBeneficiaryUseCase {
  final BeneficiariesRepository _beneficiariesRepository;

  RemoveBeneficiaryUseCase(this._beneficiariesRepository);

  Future<ApiResult<Beneficiary>> call(String beneficiaryId) =>
      _beneficiariesRepository.removeBeneficiary(beneficiaryId);
}
