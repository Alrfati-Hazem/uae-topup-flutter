import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/clients/top_up_client.dart';
import '../models/requests/add_beneficiary_request.dart';
import '../models/responses/beneficiary_response.dart';

abstract class BeneficiariesRemoteDataSource {
  Future<ApiResult<List<BeneficiaryResponse>>> getBeneficiaries();

  Future<ApiResult<BeneficiaryResponse>> addBeneficiary(
    AddBeneficiaryRequest request,
  );

  Future<ApiResult<BeneficiaryResponse>> removeBeneficiary(
    String beneficiaryId,
  );
}

@LazySingleton(as: BeneficiariesRemoteDataSource)
class BeneficiariesRemoteDataSourceImpl
    implements BeneficiariesRemoteDataSource {
  final TopUpClient _topUpClient;

  BeneficiariesRemoteDataSourceImpl(this._topUpClient);

  @override
  Future<ApiResult<List<BeneficiaryResponse>>> getBeneficiaries() =>
      apiHandler(_topUpClient.getBeneficiaries);

  @override
  Future<ApiResult<BeneficiaryResponse>> addBeneficiary(
    AddBeneficiaryRequest request,
  ) => apiHandler(() => _topUpClient.addBeneficiary(request));

  @override
  Future<ApiResult<BeneficiaryResponse>> removeBeneficiary(
    String beneficiaryId,
  ) => apiHandler(() => _topUpClient.removeBeneficiary(beneficiaryId));
}
