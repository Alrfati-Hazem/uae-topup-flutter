import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/entities/app_base_error.dart';
import '../../../../core/extensions/app_error.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../top_up/domain/policies/top_up_rules.dart';
import '../../domain/entities/beneficiary.dart';
import '../../domain/validators/beneficiary_validator.dart';
import '../../domain/validators/uae_phone_number.dart';
import '../bloc/add_beneficiary/add_beneficiary_cubit.dart';
import '../utils/uae_mobile_input_formatter.dart';

Future<Beneficiary?> showAddBeneficiarySheet(
  BuildContext context, {
  required List<Beneficiary> existingBeneficiaries,
}) {
  return showModalBottomSheet<Beneficiary>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => BlocProvider(
      create: (_) => getIt<AddBeneficiaryCubit>()..init(existingBeneficiaries),
      child: const AddBeneficiarySheet(),
    ),
  );
}

class AddBeneficiarySheet extends StatelessWidget {
  const AddBeneficiarySheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddBeneficiaryCubit, AddBeneficiaryState>(
      listenWhen: (previous, current) =>
          previous.submitStatus != current.submitStatus,
      listener: (context, state) {
        if (state.submitStatus case Success(:final data?)) {
          Navigator.of(context).pop(data);
        }
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                LocaleKeys.addBeneficiary_title.tr(),
                style: context.textTheme.titleLarge,
              ),
              SizedBox(height: 20.h),
              const _NicknameField(),
              SizedBox(height: 12.h),
              const _PhoneNumberField(),
              const _SubmitError(),
              SizedBox(height: 20.h),
              BlocBuilder<AddBeneficiaryCubit, AddBeneficiaryState>(
                buildWhen: (previous, current) =>
                    previous.submitStatus.isLoading !=
                    current.submitStatus.isLoading,
                builder: (context, state) => AppPrimaryButton(
                  label: LocaleKeys.addBeneficiary_submit.tr(),
                  isLoading: state.submitStatus.isLoading,
                  onPressed: context.read<AddBeneficiaryCubit>().submit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NicknameField extends StatelessWidget {
  const _NicknameField();

  @override
  Widget build(BuildContext context) {
    final error = context.select(
      (AddBeneficiaryCubit cubit) => cubit.state.visibleNicknameError,
    );
    return TextField(
      autofocus: true,
      maxLength: TopUpRules.nicknameMaxLength,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.next,
      onChanged: context.read<AddBeneficiaryCubit>().nicknameChanged,
      decoration: InputDecoration(
        labelText: LocaleKeys.addBeneficiary_nicknameLabel.tr(),
        hintText: LocaleKeys.addBeneficiary_nicknameHint.tr(),
        prefixIcon: const Icon(Icons.person_outline_rounded),
        errorText: switch (error) {
          null => null,
          NicknameError.empty => LocaleKeys.addBeneficiary_nicknameEmpty.tr(),
          NicknameError.tooLong => LocaleKeys.addBeneficiary_nicknameTooLong.tr(
            args: ['${TopUpRules.nicknameMaxLength}'],
          ),
        },
      ),
    );
  }
}

class _PhoneNumberField extends StatelessWidget {
  const _PhoneNumberField();

  @override
  Widget build(BuildContext context) {
    final error = context.select(
      (AddBeneficiaryCubit cubit) => cubit.state.visiblePhoneNumberError,
    );
    final cubit = context.read<AddBeneficiaryCubit>();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: TextField(
        keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.done,
        autofillHints: const [AutofillHints.telephoneNumberNational],
        inputFormatters: const [UaeMobileInputFormatter()],
        onChanged: cubit.phoneNumberChanged,
        onSubmitted: (_) => cubit.submit(),
        decoration: InputDecoration(
          labelText: LocaleKeys.addBeneficiary_phoneLabel.tr(),
          hintText: LocaleKeys.addBeneficiary_phoneHint.tr(),
          prefixIcon: const Icon(Icons.phone_iphone_rounded),
          prefixText: '${UaePhoneNumber.countryCode} ',
          errorMaxLines: 2,
          errorText: switch (error) {
            null => null,
            PhoneNumberError.empty => LocaleKeys.addBeneficiary_phoneEmpty.tr(),
            PhoneNumberError.invalid =>
              LocaleKeys.addBeneficiary_phoneInvalid.tr(),
            PhoneNumberError.duplicate =>
              LocaleKeys.addBeneficiary_phoneDuplicate.tr(),
          },
        ),
      ),
    );
  }
}

class _SubmitError extends StatelessWidget {
  const _SubmitError();

  @override
  Widget build(BuildContext context) {
    final AppBaseError? error = context.select(
      (AddBeneficiaryCubit cubit) => cubit.state.submitStatus.errorOrNull,
    );
    if (error == null || error.isSilent) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Semantics(
        liveRegion: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  error.isConnectivityIssue
                      ? Icons.wifi_off_rounded
                      : Icons.error_outline_rounded,
                  color: context.colorScheme.onErrorContainer,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    error.localizedMessage,
                    style: TextStyle(
                      color: context.colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
