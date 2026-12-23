import 'package:injectable/injectable.dart';

import '../../../../core/extensions/api_result.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/cache_fallback.dart';
import '../../domain/entities/beneficiary.dart';
import '../../domain/repositories/beneficiaries_repository.dart';
import '../datasources/beneficiaries_local_data_source.dart';
import '../datasources/beneficiaries_remote_data_source.dart';
import '../models/requests/add_beneficiary_request.dart';
import '../models/responses/beneficiary_response.dart';

@LazySingleton(as: BeneficiariesRepository)
class BeneficiariesRepositoryImpl implements BeneficiariesRepository {
  final BeneficiariesRemoteDataSource _remoteDataSource;
  final BeneficiariesLocalDataSource _localDataSource;

  BeneficiariesRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<ApiResult<List<Beneficiary>>> getBeneficiaries() async {
    final result = await fetchWithCacheFallback(
      fetch: _remoteDataSource.getBeneficiaries,
      save: _localDataSource.cacheBeneficiaries,
      readCache: _localDataSource.getCachedBeneficiaries,
    );
    return result.mapList(
      (response) => response.toEntity(),
    );
  }

  @override
  Future<ApiResult<Beneficiary>> addBeneficiary({
    required String nickname,
    required String phoneNumber,
  }) async {
    final result = await _remoteDataSource.addBeneficiary(
      AddBeneficiaryRequest(nickname: nickname, phoneNumber: phoneNumber),
    );
    await _updateCache(result);
    return result.mapData((response) => response.toEntity());
  }

  @override
  Future<ApiResult<Beneficiary>> removeBeneficiary(String beneficiaryId) async {
    final result = await _remoteDataSource.removeBeneficiary(beneficiaryId);
    await _updateCache(result);
    return result.mapData((response) => response.toEntity());
  }

  Future<void> _updateCache(ApiResult<BeneficiaryResponse> result) async {
    final beneficiary = result.dataOrNull;
    if (beneficiary == null) return;
    try {
      await _localDataSource.upsertBeneficiary(beneficiary);
    } catch (_) {}
  }
}
