import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/local_cache_service.dart';
import '../models/responses/beneficiary_response.dart';

abstract class BeneficiariesLocalDataSource {
  List<BeneficiaryResponse>? getCachedBeneficiaries();

  Future<void> cacheBeneficiaries(List<BeneficiaryResponse> beneficiaries);

  Future<void> upsertBeneficiary(BeneficiaryResponse beneficiary);
}

@LazySingleton(as: BeneficiariesLocalDataSource)
class BeneficiariesLocalDataSourceImpl implements BeneficiariesLocalDataSource {
  final LocalCacheService _cache;

  BeneficiariesLocalDataSourceImpl(this._cache);

  @override
  List<BeneficiaryResponse>? getCachedBeneficiaries() {
    final json = _cache.readJson(CacheKeys.beneficiaries);
    if (json is! List) return null;
    return json
        .whereType<Map<String, dynamic>>()
        .map(BeneficiaryResponse.fromJson)
        .toList();
  }

  @override
  Future<void> cacheBeneficiaries(List<BeneficiaryResponse> beneficiaries) =>
      _cache.writeJson(
        CacheKeys.beneficiaries,
        beneficiaries.map((b) => b.toJson()).toList(),
      );

  @override
  Future<void> upsertBeneficiary(BeneficiaryResponse beneficiary) async {
    final cached = getCachedBeneficiaries();
    if (cached == null) return;
    final updated = [
      for (final item in cached)
        if (item.id != beneficiary.id) item,
      if (beneficiary.isActive ?? true) beneficiary,
    ];
    final originalIndex = cached.indexWhere((b) => b.id == beneficiary.id);
    if (originalIndex >= 0 && (beneficiary.isActive ?? true)) {
      updated
        ..removeLast()
        ..insert(originalIndex, beneficiary);
    }
    await cacheBeneficiaries(updated);
  }
}
