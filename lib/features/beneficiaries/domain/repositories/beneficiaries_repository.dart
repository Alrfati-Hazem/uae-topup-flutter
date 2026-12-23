import '../../../../core/network/api_result.dart';
import '../entities/beneficiary.dart';

abstract class BeneficiariesRepository {
  Future<ApiResult<List<Beneficiary>>> getBeneficiaries();

  Future<ApiResult<Beneficiary>> addBeneficiary({
    required String nickname,
    required String phoneNumber,
  });

  Future<ApiResult<Beneficiary>> removeBeneficiary(String beneficiaryId);
}
