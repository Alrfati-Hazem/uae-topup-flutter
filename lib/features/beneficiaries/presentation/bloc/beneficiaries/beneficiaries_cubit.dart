import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/models/base_status.dart';
import '../../../../../core/network/api_result.dart';
import '../../../../top_up/domain/policies/top_up_rules.dart';
import '../../../domain/entities/beneficiary.dart';
import '../../../domain/usecases/get_beneficiaries_use_case.dart';
import '../../../domain/usecases/remove_beneficiary_use_case.dart';

part 'beneficiaries_cubit.freezed.dart';
part 'beneficiaries_state.dart';

@injectable
class BeneficiariesCubit extends Cubit<BeneficiariesState> {
  final GetBeneficiariesUseCase _getBeneficiariesUseCase;
  final RemoveBeneficiaryUseCase _removeBeneficiaryUseCase;

  BeneficiariesCubit(
    this._getBeneficiariesUseCase,
    this._removeBeneficiaryUseCase,
  ) : super(const BeneficiariesState());

  int _generation = 0;

  void reset() {
    _generation++;
    emit(const BeneficiariesState());
  }

  Future<void> load() async {
    if (state.status.isLoading) return;
    final generation = _generation;
    emit(state.copyWith(status: const BaseStatus.loading()));

    final result = await _getBeneficiariesUseCase();
    if (isClosed || generation != _generation) return;

    switch (result) {
      case ApiSuccess(:final response):
        emit(
          state.copyWith(
            status: const BaseStatus.success(),
            beneficiaries: response.data.where((b) => b.isActive).toList(),
            isFromCache: response.isFromCache,
          ),
        );
      case ApiFailure(:final error):
        emit(state.copyWith(status: BaseStatus.failure(error)));
    }
  }

  void upsert(Beneficiary beneficiary) {
    final index = state.beneficiaries.indexWhere((b) => b.id == beneficiary.id);
    final updated = [...state.beneficiaries];
    if (!beneficiary.isActive) {
      updated.removeWhere((b) => b.id == beneficiary.id);
    } else if (index == -1) {
      updated.add(beneficiary);
    } else {
      updated[index] = beneficiary;
    }
    emit(state.copyWith(beneficiaries: updated));
  }

  Future<void> remove(String beneficiaryId) async {
    if (state.removingIds.contains(beneficiaryId)) return;
    emit(
      state.copyWith(
        removingIds: {...state.removingIds, beneficiaryId},
        removeStatus: const BaseStatus.loading(),
      ),
    );

    final generation = _generation;
    final result = await _removeBeneficiaryUseCase(beneficiaryId);
    if (isClosed || generation != _generation) return;
    final removingIds = {...state.removingIds}..remove(beneficiaryId);

    switch (result) {
      case ApiSuccess(:final response):
        emit(
          state.copyWith(
            beneficiaries: state.beneficiaries
                .where((b) => b.id != beneficiaryId)
                .toList(),
            removingIds: removingIds,
            removeStatus: BaseStatus.success(response.data),
          ),
        );
      case ApiFailure(:final error):
        emit(
          state.copyWith(
            removingIds: removingIds,
            removeStatus: BaseStatus.failure(error),
          ),
        );
    }
  }

  Beneficiary? findById(String id) =>
      state.beneficiaries.where((b) => b.id == id).firstOrNull;
}
