import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../services/connectivity_service.dart';

part 'connectivity_cubit.freezed.dart';
part 'connectivity_state.dart';

@injectable
class ConnectivityCubit extends Cubit<ConnectivityState> {
  final ConnectivityService _connectivityService;
  StreamSubscription<bool>? _subscription;

  ConnectivityCubit(this._connectivityService)
    : super(const ConnectivityState());

  Future<void> init() async {
    _subscription ??= _connectivityService.onStatusChange.listen(_update);
    _update(await _connectivityService.isOnline);
  }

  void _update(bool isOnline) {
    if (isClosed || isOnline == state.isOnline) return;
    emit(
      state.copyWith(
        isOnline: isOnline,
        reconnectCount: isOnline
            ? state.reconnectCount + 1
            : state.reconnectCount,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
