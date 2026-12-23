import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/bloc/connectivity/connectivity_cubit.dart';
import 'package:uae_topup/core/config/app_config.dart';
import 'package:uae_topup/core/di/injection.dart';
import 'package:uae_topup/core/entities/app_error_resolver.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/core/services/connectivity_service.dart';
import 'package:uae_topup/features/account/domain/entities/user.dart';
import 'package:uae_topup/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:uae_topup/features/auth/presentation/bloc/sign_in/sign_in_cubit.dart';
import 'package:uae_topup/features/auth/presentation/pages/login_page.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

class _MockSignIn extends Mock implements SignInUseCase {}

class _MockConnectivity extends Mock implements ConnectivityService {}

void main() {
  late _MockSignIn signIn;

  void answer(ApiResult<User> result) => when(
    () => signIn(
      phoneNumber: any(named: 'phoneNumber'),
      password: any(named: 'password'),
    ),
  ).thenAnswer((_) async => result);

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pumpPage(WidgetTester tester) {
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final connectivity = _MockConnectivity();
    when(() => connectivity.isOnline).thenAnswer((_) async => true);
    when(
      () => connectivity.onStatusChange,
    ).thenAnswer((_) => const Stream.empty());

    return pumpLocalizedApp(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ConnectivityCubit(connectivity)),
          BlocProvider(create: (_) => SignInCubit(signIn)),
        ],
        child: const LoginPage(),
      ),
    );
  }

  setUp(() {
    signIn = _MockSignIn();
    getIt.registerSingleton(const AppConfig());
  });

  tearDown(getIt.reset);

  testWidgets('lists a verified and an unverified demo account', (
    tester,
  ) async {
    await pumpPage(tester);

    expect(find.text('Hazem Yousef'), findsOneWidget);
    expect(find.text('Not verified'), findsOneWidget);
    expect(find.text('AED 500 per beneficiary each month'), findsOneWidget);
    expect(find.text('Yazan Khalid'), findsOneWidget);
    expect(find.text('Verified'), findsOneWidget);
    expect(find.text('AED 1,000 per beneficiary each month'), findsOneWidget);
  });

  testWidgets('tapping a demo account signs in with it', (tester) async {
    answer(ApiResult.success(BaseResponse(data: buildUser())));
    await pumpPage(tester);

    await tester.ensureVisible(find.text('Yazan Khalid'));
    await tester.tap(find.text('Yazan Khalid'));
    await settle(tester);

    verify(
      () => signIn(phoneNumber: '+971504445566', password: 'demo1234'),
    ).called(1);
    expect(find.text('504445566'), findsOneWidget);
  });

  testWidgets('asks for both fields before signing in', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.text('Sign in'));
    await settle(tester);

    expect(find.text('Enter a mobile number.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
  });

  testWidgets('a wrong password shows why in a toast', (tester) async {
    answer(
      ApiResult.failure(
        AppErrorResolver.resolve(
          statusCode: 401,
          codeBE: TopUpErrorCodes.invalidCredentials,
        ),
      ),
    );
    await pumpPage(tester);

    await tester.enterText(find.byType(TextField).first, '501112233');
    await tester.enterText(find.byType(TextField).last, 'wrong');
    await tester.tap(find.text('Sign in'));
    await settle(tester);

    verify(
      () => signIn(phoneNumber: '+971501112233', password: 'wrong'),
    ).called(1);
    expect(find.text('Incorrect mobile number or password.'), findsOneWidget);
    await flushToasts(tester);
  });

  testWidgets('the password can be shown and hidden', (tester) async {
    await pumpPage(tester);
    bool isObscured() =>
        tester.widget<TextField>(find.byType(TextField).last).obscureText;

    expect(isObscured(), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(isObscured(), isFalse);
    expect(find.byTooltip('Hide password'), findsOneWidget);
  });
}
