import 'package:injectable/injectable.dart';

import '../../../../core/entities/app_base_error.dart';
import '../../../../core/entities/app_error_resolver.dart';
import '../../../../core/errors/top_up_errors.dart';
import '../../../../core/network/api_result.dart';
import '../entities/beneficiary.dart';
import '../repositories/beneficiaries_repository.dart';
import '../validators/beneficiary_validator.dart';
import '../validators/uae_phone_number.dart';

class AddBeneficiaryParams {
  final String nickname;
  final String phoneNumber;

  final List<Beneficiary> existingBeneficiaries;

  const AddBeneficiaryParams({
    required this.nickname,
    required this.phoneNumber,
    required this.existingBeneficiaries,
  });
}

@lazySingleton
class AddBeneficiaryUseCase {
  final BeneficiariesRepository _beneficiariesRepository;

  AddBeneficiaryUseCase(this._beneficiariesRepository);

  Future<ApiResult<Beneficiary>> call(AddBeneficiaryParams params) async {
    final validationError = _validate(params);
    if (validationError != null) return ApiResult.failure(validationError);

    return _beneficiariesRepository.addBeneficiary(
      nickname: params.nickname.trim(),
      phoneNumber: UaePhoneNumber.normalize(params.phoneNumber)!,
    );
  }

  AppBaseError? _validate(AddBeneficiaryParams params) {
    final String? code;
    if (BeneficiaryValidator.validateCanAdd(params.existingBeneficiaries) !=
        null) {
      code = TopUpErrorCodes.beneficiaryLimitReached;
    } else if (BeneficiaryValidator.validateNickname(params.nickname) != null) {
      code = TopUpErrorCodes.invalidNickname;
    } else {
      code = switch (BeneficiaryValidator.validatePhoneNumber(
        params.phoneNumber,
        existingBeneficiaries: params.existingBeneficiaries,
      )) {
        null => null,
        PhoneNumberError.duplicate => TopUpErrorCodes.duplicateBeneficiary,
        PhoneNumberError.empty ||
        PhoneNumberError.invalid => TopUpErrorCodes.invalidPhoneNumber,
      };
    }

    return code == null
        ? null
        : AppErrorResolver.resolve(statusCode: null, codeBE: code);
  }
}
