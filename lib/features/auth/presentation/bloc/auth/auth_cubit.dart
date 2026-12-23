import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/services/auth_session.dart';
import '../../../domain/usecases/sign_out_use_case.dart';

enum AuthStatus { signedIn, signedOut, expired }

@injectable
class AuthCubit extends Cubit<AuthStatus> {
  final AuthSession _session;
  final SignOutUseCase _signOutUseCase;
  late final List<StreamSubscription<Object?>> _subscriptions;
  bool _isEnding = false;

  AuthCubit(this._session, this._signOutUseCase)
    : super(_session.isSignedIn ? AuthStatus.signedIn : AuthStatus.signedOut) {
    _subscriptions = [
      _session.changes
          .where((isSignedIn) => isSignedIn)
          .listen((_) => emit(AuthStatus.signedIn)),
      _session.expired.listen((_) => _end(AuthStatus.expired)),
    ];
  }

  Future<void> signOut() => _end(AuthStatus.signedOut);

  Future<void> _end(AuthStatus status) async {
    if (state != AuthStatus.signedIn || _isEnding) return;
    _isEnding = true;
    try {
      await _signOutUseCase();
    } finally {
      _isEnding = false;
    }
    if (!isClosed) emit(status);
  }

  @override
  Future<void> close() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    return super.close();
  }
}
