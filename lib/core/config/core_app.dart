import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import '../../features/account/presentation/bloc/user/user_cubit.dart';
import '../../features/auth/presentation/bloc/auth/auth_cubit.dart';
import '../../features/beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';
import '../../gen/translations/locale_keys.g.dart';
import '../bloc/connectivity/connectivity_cubit.dart';
import '../bloc/theme/theme_cubit.dart';
import '../di/injection.dart';
import '../extensions/context.dart';
import '../routes/app_router.dart';
import '../routes/app_router.gr.dart';
import '../services/auth_session.dart';
import '../theme/app_screen_util.dart';
import '../theme/app_theme.dart';
import '../widgets/app_toast.dart';

class CoreApp extends StatelessWidget {
  const CoreApp({super.key});

  static T _loadIfSignedIn<T>(T cubit, void Function(T cubit) load) {
    if (getIt<AuthSession>().isSignedIn) load(cubit);
    return cubit;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<ConnectivityCubit>()..init(),
          lazy: false,
        ),
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        BlocProvider(create: (_) => getIt<AuthCubit>(), lazy: false),
        BlocProvider(
          create: (_) => _loadIfSignedIn(getIt<UserCubit>(), (c) => c.load()),
          lazy: false,
        ),
        BlocProvider(
          create: (_) =>
              _loadIfSignedIn(getIt<BeneficiariesCubit>(), (c) => c.load()),
          lazy: false,
        ),
      ],
      child: AppScreenUtilInit(
        builder: (_) => BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (_, themeMode) => ToastificationWrapper(
            config: AppToast.config,
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (_) => LocaleKeys.app_title.tr(),
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              routerConfig: getIt<AppRouter>().config(),
              localizationsDelegates: context.appLocalizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              builder: (context, child) => _SessionListener(child: child!),
            ),
          ),
        ),
      ),
    );
  }
}

class _SessionListener extends StatelessWidget {
  final Widget child;

  const _SessionListener({required this.child});

  void _onChanged(BuildContext context, AuthStatus status) {
    final router = getIt<AppRouter>();
    final userCubit = context.read<UserCubit>();
    final beneficiariesCubit = context.read<BeneficiariesCubit>();

    if (status == AuthStatus.signedIn) {
      userCubit.load();
      beneficiariesCubit.load();
      router.replaceAll([const HomeRoute()]);
      return;
    }

    userCubit.reset();
    beneficiariesCubit.reset();
    router.replaceAll([const LoginRoute()]);
    if (status == AuthStatus.expired) {
      AppToast.showWarning(context, LocaleKeys.auth_sessionExpired.tr());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthStatus>(
      listenWhen: (previous, current) => previous != current,
      listener: _onChanged,
      child: child,
    );
  }
}
