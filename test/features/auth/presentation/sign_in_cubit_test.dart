import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/models/base_status.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/features/account/domain/entities/user.dart';
import 'package:uae_topup/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:uae_topup/features/auth/presentation/bloc/sign_in/sign_in_cubit.dart';

import '../../../helpers/cubit_test_helpers.dart';
import '../../../helpers/fixtures.dart';

class _MockSignIn extends Mock implements SignInUseCase {}

void main() {
  late _MockSignIn signIn;
  late SignInCubit cubit;

  void answer(ApiResult<User> result) => when(
    () => signIn(
      phoneNumber: any(named: 'phoneNumber'),
      password: any(named: 'password'),
    ),
  ).thenAnswer((_) async => result);

  setUp(() {
    signIn = _MockSignIn();
    cubit = SignInCubit(signIn);
  });

  tearDown(() => cubit.close());

  test('submitting empty fields shows errors and calls nothing', () async {
    await cubit.submit();

    expect(cubit.state.visiblePhoneNumberError, SignInPhoneError.empty);
    expect(cubit.state.showPasswordError, isTrue);
    verifyNever(
      () => signIn(
        phoneNumber: any(named: 'phoneNumber'),
        password: any(named: 'password'),
      ),
    );
  });

  test('an invalid number is flagged', () async {
    cubit
      ..phoneNumberChanged('0431234567')
      ..passwordChanged('demo1234');
    await cubit.submit();

    expect(cubit.state.visiblePhoneNumberError, SignInPhoneError.invalid);
  });

  test('submits the number in international format', () async {
    answer(ApiResult.success(BaseResponse(data: buildUser())));
    cubit
      ..phoneNumberChanged('050 111 2233')
      ..passwordChanged('demo1234');

    await cubit.submit();

    verify(
      () => signIn(phoneNumber: '+971501112233', password: 'demo1234'),
    ).called(1);
    expect(cubit.state.status, const BaseStatus<void>.success());
  });

  test('a demo account signs in straight away', () async {
    answer(ApiResult.success(BaseResponse(data: buildUser())));

    await expectEmits(
      cubit,
      () => cubit.signInWithDemo(
        phoneNumber: '+971504445566',
        password: 'demo1234',
      ),
      [
        const SignInState(phoneNumber: '504445566', password: 'demo1234'),
        const SignInState(
          phoneNumber: '504445566',
          password: 'demo1234',
          status: BaseStatus.loading(),
          demoPhoneNumber: '+971504445566',
        ),
        const SignInState(
          phoneNumber: '504445566',
          password: 'demo1234',
          status: BaseStatus.success(),
          demoPhoneNumber: '+971504445566',
        ),
      ],
    );
  });

  test('a refused sign in keeps the error for the toast', () async {
    const error = AppBaseError.validation(message: 'nope');
    answer(const ApiResult.failure(error));

    await cubit.signInWithDemo(
      phoneNumber: '+971504445566',
      password: 'wrong',
    );

    expect(cubit.state.status.errorOrNull, error);
    expect(cubit.state.demoPhoneNumber, isNull);
    expect(cubit.state.isSubmitting, isFalse);
  });
}
