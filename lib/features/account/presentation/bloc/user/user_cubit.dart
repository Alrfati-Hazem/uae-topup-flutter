import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/models/base_status.dart';
import '../../../../../core/network/api_result.dart';
import '../../../../top_up/domain/entities/top_up_receipt.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/get_user_use_case.dart';

part 'user_cubit.freezed.dart';
part 'user_state.dart';

@injectable
class UserCubit extends Cubit<UserState> {
  final GetUserUseCase _getUserUseCase;

  int _generation = 0;

  UserCubit(this._getUserUseCase) : super(const UserState());

  Future<void> load() async {
    if (state.status.isLoading) return;
    final generation = _generation;
    emit(state.copyWith(status: const BaseStatus.loading()));

    final result = await _getUserUseCase();
    if (isClosed || generation != _generation) return;

    switch (result) {
      case ApiSuccess(:final response):
        emit(
          state.copyWith(
            status: const BaseStatus.success(),
            user: response.data,
            isFromCache: response.isFromCache,
          ),
        );
      case ApiFailure(:final error):
        emit(state.copyWith(status: BaseStatus.failure(error)));
    }
  }

  void applyTopUpReceipt(TopUpReceipt receipt) {
    emit(state.copyWith(user: receipt.user, isFromCache: false));
  }

  void reset() {
    _generation++;
    emit(const UserState());
  }
}
