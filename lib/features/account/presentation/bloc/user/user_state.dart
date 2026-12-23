part of 'user_cubit.dart';

@freezed
sealed class UserState with _$UserState {
  const UserState._();

  const factory UserState({
    @Default(BaseStatus.initial()) BaseStatus<void> status,
    User? user,
    @Default(false) bool isFromCache,
  }) = _UserState;

  bool get isInitialLoading =>
      user == null && (status.isInitial || status.isLoading);
}
