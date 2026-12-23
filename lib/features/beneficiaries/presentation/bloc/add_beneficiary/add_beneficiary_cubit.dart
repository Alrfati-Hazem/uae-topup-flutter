import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/models/base_status.dart';
import '../../../../../core/network/api_result.dart';
import '../../../domain/entities/beneficiary.dart';
import '../../../domain/usecases/add_beneficiary_use_case.dart';
import '../../../domain/validators/beneficiary_validator.dart';

part 'add_beneficiary_cubit.freezed.dart';
part 'add_beneficiary_state.dart';

@injectable
class AddBeneficiaryCubit extends Cubit<AddBeneficiaryState> {
  final AddBeneficiaryUseCase _addBeneficiaryUseCase;

  AddBeneficiaryCubit(this._addBeneficiaryUseCase)
    : super(const AddBeneficiaryState());

  void init(List<Beneficiary> existingBeneficiaries) {
    emit(state.copyWith(existingBeneficiaries: existingBeneficiaries));
  }

  void nicknameChanged(String value) => emit(
    state.copyWith(nickname: value, submitStatus: const BaseStatus.changed()),
  );

  void phoneNumberChanged(String value) => emit(
    state.copyWith(
      phoneNumber: value,
      submitStatus: const BaseStatus.changed(),
    ),
  );

  Future<void> submit() async {
    if (state.submitStatus.isLoading) return;

    emit(state.copyWith(showErrors: true));
    if (!state.isFormValid) return;

    emit(state.copyWith(submitStatus: const BaseStatus.loading()));
    final result = await _addBeneficiaryUseCase(
      AddBeneficiaryParams(
        nickname: state.nickname,
        phoneNumber: state.phoneNumber,
        existingBeneficiaries: state.existingBeneficiaries,
      ),
    );
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final response):
        emit(state.copyWith(submitStatus: BaseStatus.success(response.data)));
      case ApiFailure(:final error):
        emit(state.copyWith(submitStatus: BaseStatus.failure(error)));
    }
  }
}
