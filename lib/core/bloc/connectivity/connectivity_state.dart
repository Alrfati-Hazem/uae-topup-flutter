part of 'connectivity_cubit.dart';

@freezed
sealed class ConnectivityState with _$ConnectivityState {
  const factory ConnectivityState({
    @Default(true) bool isOnline,
    @Default(0) int reconnectCount,
  }) = _ConnectivityState;
}
