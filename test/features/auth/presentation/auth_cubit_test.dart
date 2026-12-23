import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/services/auth_session.dart';
import 'package:uae_topup/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:uae_topup/features/auth/presentation/bloc/auth/auth_cubit.dart';

import '../../../helpers/cubit_test_helpers.dart';
import '../../../helpers/fakes.dart';

class _MockSignOut extends Mock implements SignOutUseCase {}

void main() {
  late AuthSession session;
  late _MockSignOut signOut;

  AuthCubit buildCubit({String? savedToken}) {
    session = AuthSession(InMemorySessionStorage(), token: savedToken);
    when(() => signOut()).thenAnswer((_) => session.end());
    return AuthCubit(session, signOut);
  }

  setUp(() => signOut = _MockSignOut());

  test('starts signed in when a token was saved', () async {
    final cubit = buildCubit(savedToken: 'token');
    addTearDown(cubit.close);

    expect(cubit.state, AuthStatus.signedIn);
  });

  test('starts signed out without a saved token', () async {
    final cubit = buildCubit();
    addTearDown(cubit.close);

    expect(cubit.state, AuthStatus.signedOut);
  });

  test('follows the session when the user signs in', () async {
    final cubit = buildCubit();
    addTearDown(cubit.close);

    await expectEmits(cubit, () => session.start('token'), [
      AuthStatus.signedIn,
    ]);
  });

  test('signing out ends the session', () async {
    final cubit = buildCubit(savedToken: 'token');
    addTearDown(cubit.close);

    await expectEmits(cubit, cubit.signOut, [AuthStatus.signedOut]);
    expect(session.isSignedIn, isFalse);
  });

  test('a rejected token signs the user out once, as expired', () async {
    final cubit = buildCubit(savedToken: 'token');
    addTearDown(cubit.close);

    await expectEmits(cubit, () async {
      session
        ..expire()
        ..expire();
      await Future<void>.delayed(Duration.zero);
    }, [AuthStatus.expired]);
    verify(() => signOut()).called(1);
  });
}
