import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/widgets/app_base_screen.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/theme_toggle_button.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../beneficiaries/presentation/utils/uae_mobile_input_formatter.dart';
import '../bloc/sign_in/sign_in_cubit.dart';
import '../utils/demo_account.dart';
import '../widgets/demo_account_card.dart';

@RoutePage()
class LoginPage extends StatefulWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) =>
      BlocProvider(create: (_) => getIt<SignInCubit>(), child: this);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _toggleLanguage() {
    final isArabic = context.locale.languageCode == 'ar';
    context.setLocale(Locale(isArabic ? 'en' : 'ar'));
  }

  void _submit() {
    FocusManager.instance.primaryFocus?.unfocus();
    context.read<SignInCubit>().submit();
  }

  void _signInWithDemo(DemoAccount account) {
    FocusManager.instance.primaryFocus?.unfocus();
    _phoneController.text =
        UaePhoneNumber.nationalNumber(account.phoneNumber) ?? '';
    _passwordController.text = DemoAccount.password;
    context.read<SignInCubit>().signInWithDemo(
      phoneNumber: account.phoneNumber,
      password: DemoAccount.password,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInCubit, SignInState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.status.isFailure,
      listener: (context, state) =>
          AppToast.showError(context, state.status.errorOrNull),
      child: AppBaseScreen(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppPadding.page,
              4.h,
              AppPadding.page,
              AppPadding.section,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ThemeToggleButton(color: context.colorScheme.primary),
                    IconButton(
                      tooltip: LocaleKeys.common_switchLanguage.tr(),
                      icon: const Icon(Icons.translate_rounded),
                      color: context.colorScheme.primary,
                      onPressed: _toggleLanguage,
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                const _Header(),
                SizedBox(height: 28.h),
                AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _PhoneNumberField(
                        controller: _phoneController,
                        onSubmitted: _passwordFocus.requestFocus,
                      ),
                      SizedBox(height: 14.h),
                      _PasswordField(
                        controller: _passwordController,
                        focusNode: _passwordFocus,
                        onSubmitted: _submit,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22.h),
                BlocBuilder<SignInCubit, SignInState>(
                  buildWhen: (previous, current) =>
                      previous.status != current.status ||
                      previous.demoPhoneNumber != current.demoPhoneNumber,
                  builder: (context, state) => AppPrimaryButton(
                    label: LocaleKeys.auth_signIn.tr(),
                    icon: Icons.login_rounded,
                    isLoading: state.isSigningInWithForm,
                    onPressed: state.isSubmitting ? null : _submit,
                  ),
                ),
                if (getIt<AppConfig>().usesMockApi) ...[
                  SizedBox(height: 36.h),
                  _DemoAccounts(onSelected: _signInWithDemo),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: colors.balanceCardGradient,
            ),
            borderRadius: BorderRadius.circular(18.r),
            boxShadow: [
              BoxShadow(
                color: colors.balanceCardGradient.first.withValues(alpha: 0.3),
                blurRadius: 18.r,
                offset: Offset(0, 8.h),
              ),
            ],
          ),
          child: SizedBox.square(
            dimension: 60.r,
            child: Icon(
              Icons.phone_iphone_rounded,
              size: 30.r,
              color: colors.onBalanceCard,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Text(
          LocaleKeys.app_title.tr(),
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
        SizedBox(height: 4.h),
        Semantics(
          header: true,
          child: Text(
            LocaleKeys.auth_welcomeTitle.tr(),
            style: context.textTheme.headlineMedium,
          ),
        ),
      ],
    );
  }
}

class _PhoneNumberField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSubmitted;

  const _PhoneNumberField({
    required this.controller,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignInCubit>();
    final error = context.select(
      (SignInCubit cubit) => cubit.state.visiblePhoneNumberError,
    );
    final isSubmitting = context.select(
      (SignInCubit cubit) => cubit.state.isSubmitting,
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: TextField(
        controller: controller,
        enabled: !isSubmitting,
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.next,
        autofillHints: const [AutofillHints.telephoneNumberNational],
        inputFormatters: const [UaeMobileInputFormatter()],
        onChanged: cubit.phoneNumberChanged,
        onSubmitted: (_) => onSubmitted(),
        decoration: InputDecoration(
          labelText: LocaleKeys.auth_phoneLabel.tr(),
          hintText: LocaleKeys.addBeneficiary_phoneHint.tr(),
          prefixIcon: const Icon(Icons.phone_iphone_rounded),
          prefixText: '${UaePhoneNumber.countryCode} ',
          errorMaxLines: 2,
          errorText: switch (error) {
            null => null,
            SignInPhoneError.empty => LocaleKeys.addBeneficiary_phoneEmpty.tr(),
            SignInPhoneError.invalid =>
              LocaleKeys.addBeneficiary_phoneInvalid.tr(),
          },
        ),
      ),
    );
  }
}

class _PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmitted;

  const _PasswordField({
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
  });

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignInCubit>();
    final showError = context.select(
      (SignInCubit cubit) => cubit.state.showPasswordError,
    );
    final isSubmitting = context.select(
      (SignInCubit cubit) => cubit.state.isSubmitting,
    );

    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      enabled: !isSubmitting,
      obscureText: _isObscured,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.password],
      onChanged: cubit.passwordChanged,
      onSubmitted: (_) => widget.onSubmitted(),
      decoration: InputDecoration(
        labelText: LocaleKeys.auth_passwordLabel.tr(),
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          tooltip: _isObscured
              ? LocaleKeys.auth_showPassword.tr()
              : LocaleKeys.auth_hidePassword.tr(),
          icon: Icon(
            _isObscured
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: () => setState(() => _isObscured = !_isObscured),
        ),
        errorText: showError ? LocaleKeys.auth_passwordEmpty.tr() : null,
      ),
    );
  }
}

class _DemoAccounts extends StatelessWidget {
  final ValueChanged<DemoAccount> onSelected;

  const _DemoAccounts({required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SignInCubit>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: LocaleKeys.auth_demoAccountsTitle.tr(),
          subtitle: LocaleKeys.auth_demoAccountsSubtitle.tr(
            namedArgs: {'password': DemoAccount.password},
          ),
        ),
        SizedBox(height: 12.h),
        for (final account in DemoAccount.all) ...[
          DemoAccountCard(
            account: account,
            isLoading:
                state.isSubmitting &&
                state.demoPhoneNumber == account.phoneNumber,
            onTap: state.isSubmitting ? null : () => onSelected(account),
          ),
          SizedBox(height: 12.h),
        ],
      ],
    );
  }
}
