import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uae_topup/core/bloc/connectivity/connectivity_cubit.dart';
import 'package:uae_topup/core/di/injection.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/core/services/connectivity_service.dart';
import 'package:uae_topup/features/account/domain/usecases/get_user_use_case.dart';
import 'package:uae_topup/features/account/presentation/bloc/user/user_cubit.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/get_beneficiaries_use_case.dart';
import 'package:uae_topup/features/beneficiaries/domain/usecases/remove_beneficiary_use_case.dart';
import 'package:uae_topup/features/beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_rules.dart';
import 'package:uae_topup/features/top_up/domain/usecases/get_top_up_options_use_case.dart';
import 'package:uae_topup/features/top_up/domain/usecases/perform_top_up_use_case.dart';
import 'package:uae_topup/features/top_up/presentation/bloc/top_up/top_up_cubit.dart';
import 'package:uae_topup/features/top_up/presentation/pages/top_up_page.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/amount_option_tile.dart';
import 'package:uuid/uuid.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

class _MockGetUser extends Mock implements GetUserUseCase {}

class _MockGetBeneficiaries extends Mock implements GetBeneficiariesUseCase {}

class _MockRemove extends Mock implements RemoveBeneficiaryUseCase {}

class _MockGetOptions extends Mock implements GetTopUpOptionsUseCase {}

class _MockPerform extends Mock implements PerformTopUpUseCase {}

class _MockConnectivity extends Mock implements ConnectivityService {}

void main() {
  late UserCubit userCubit;
  late BeneficiariesCubit beneficiariesCubit;
  late ConnectivityCubit connectivityCubit;

  setUp(() async {
    await getIt.reset();
    final getOptions = _MockGetOptions();
    when(() => getOptions()).thenAnswer(
      (_) async => ApiResult.success(
        BaseResponse(data: TopUpRules.defaultOptions),
      ),
    );
    getIt.registerFactory(
      () => TopUpCubit(
        getOptions,
        _MockPerform(),
        const TopUpPolicy(),
        const Uuid(),
      ),
    );

    final getUser = _MockGetUser();
    when(() => getUser()).thenAnswer(
      (_) async => ApiResult.success(BaseResponse(data: buildUser())),
    );
    final getBeneficiaries = _MockGetBeneficiaries();
    when(() => getBeneficiaries()).thenAnswer(
      (_) async => ApiResult.success(
        BaseResponse(data: [buildBeneficiary(monthlyAed: 450)]),
      ),
    );
    final connectivity = _MockConnectivity();
    when(() => connectivity.isOnline).thenAnswer((_) async => true);
    when(
      () => connectivity.onStatusChange,
    ).thenAnswer((_) => const Stream.empty());

    userCubit = UserCubit(getUser);
    beneficiariesCubit = BeneficiariesCubit(getBeneficiaries, _MockRemove());
    connectivityCubit = ConnectivityCubit(connectivity);
    await userCubit.load();
    await beneficiariesCubit.load();
  });

  Future<void> pumpPage(WidgetTester tester) {
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    return pumpLocalizedApp(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: userCubit),
          BlocProvider.value(value: beneficiariesCubit),
          BlocProvider.value(value: connectivityCubit),
        ],
        child: Builder(
          builder: (context) =>
              const TopUpPage(beneficiaryId: 'ben_1').wrappedRoute(context),
        ),
      ),
    );
  }

  testWidgets('shows every option, with the over-limit ones disabled', (
    tester,
  ) async {
    await pumpPage(tester);

    expect(find.byType(AmountOptionTile), findsNWidgets(7));
    expect(find.text('Over limit'), findsNWidgets(2));
    expect(find.text('Select an amount'), findsOneWidget);
  });

  testWidgets('selecting an amount shows the summary with the fee', (
    tester,
  ) async {
    await pumpPage(tester);

    await tester.tap(find.text('AED 20'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Service fee'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Service fee'), findsOneWidget);
    expect(find.text('AED 23.00'), findsOneWidget);
    expect(find.text('Top up AED 20'), findsOneWidget);
  });
}
