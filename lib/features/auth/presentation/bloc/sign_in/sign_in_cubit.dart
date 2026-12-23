import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/models/base_status.dart';
import '../../../../../core/network/api_result.dart';
import '../../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../domain/usecases/sign_in_use_case.dart';

part 'sign_in_cubit.freezed.dart';
part 'sign_in_state.dart';

@injectable
class SignInCubit extends Cubit<SignInState> {
  final SignInUseCase _signInUseCase;

  SignInCubit(this._signInUseCase) : super(const SignInState());

  void phoneNumberChanged(String value) =>
      emit(state.copyWith(phoneNumber: value));

  void passwordChanged(String value) => emit(state.copyWith(password: value));

  Future<void> submit() async {
    if (state.isSubmitting) return;
    final phoneNumber = UaePhoneNumber.normalize(state.phoneNumber);
    if (phoneNumber == null || state.isPasswordMissing) {
      emit(state.copyWith(showErrors: true));
      return;
    }
    await _signIn(phoneNumber, state.password, demoPhoneNumber: null);
  }

  Future<void> signInWithDemo({
    required String phoneNumber,
    required String password,
  }) async {
    if (state.isSubmitting) return;
    emit(
      state.copyWith(
        phoneNumber: UaePhoneNumber.nationalNumber(phoneNumber) ?? phoneNumber,
        password: password,
        showErrors: false,
      ),
    );
    await _signIn(phoneNumber, password, demoPhoneNumber: phoneNumber);
  }

  Future<void> _signIn(
    String phoneNumber,
    String password, {
    required String? demoPhoneNumber,
  }) async {
    emit(
      state.copyWith(
        status: const BaseStatus.loading(),
        demoPhoneNumber: demoPhoneNumber,
      ),
    );
    final result = await _signInUseCase(
      phoneNumber: phoneNumber,
      password: password,
    );
    if (isClosed) return;
    switch (result) {
      case ApiSuccess():
        emit(state.copyWith(status: const BaseStatus.success()));
      case ApiFailure(:final error):
        emit(
          state.copyWith(
            status: BaseStatus.failure(error),
            demoPhoneNumber: null,
          ),
        );
    }
  }
}
