import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/network/mock/fake_top_up_server.dart';
import '../../../../core/network/mock/network_simulator.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../account/presentation/bloc/user/user_cubit.dart';
import '../../../beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';

Future<void> showDevToolsSheet(BuildContext context) {
  final userCubit = context.read<UserCubit>();
  final beneficiariesCubit = context.read<BeneficiariesCubit>();
  final userId = userCubit.state.user?.id;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => DevToolsSheet(
      userId: userId,
      onServerDataChanged: () {
        userCubit.load();
        beneficiariesCubit.load();
      },
    ),
  );
}

class DevToolsSheet extends StatefulWidget {
  final String? userId;
  final VoidCallback onServerDataChanged;

  const DevToolsSheet({
    super.key,
    required this.userId,
    required this.onServerDataChanged,
  });

  @override
  State<DevToolsSheet> createState() => _DevToolsSheetState();
}

class _DevToolsSheetState extends State<DevToolsSheet> {
  final FakeTopUpServer _server = getIt<FakeTopUpServer>();
  final NetworkSimulator _simulator = getIt<NetworkSimulator>();

  static const _defaultLatency = Duration(milliseconds: 600);
  static const _slowLatency = Duration(seconds: 3);

  void _changeServerData(VoidCallback change) {
    setState(change);
    widget.onServerDataChanged();
    AppToast.showSuccess(context, LocaleKeys.devTools_done.tr());
  }

  @override
  Widget build(BuildContext context) {
    final userId = widget.userId;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.devTools_title.tr(),
                  style: context.textTheme.titleLarge,
                ),
                SizedBox(height: 4.h),
                Text(
                  LocaleKeys.devTools_subtitle.tr(),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          SwitchListTile(
            title: Text(LocaleKeys.devTools_offline.tr()),
            subtitle: Text(LocaleKeys.devTools_offlineSubtitle.tr()),
            value: _simulator.isOffline,
            onChanged: (value) => setState(() => _simulator.isOffline = value),
          ),
          SwitchListTile(
            title: Text(LocaleKeys.devTools_failures.tr()),
            subtitle: Text(LocaleKeys.devTools_failuresSubtitle.tr()),
            value: _simulator.failureRate > 0,
            onChanged: (value) =>
                setState(() => _simulator.failureRate = value ? 0.3 : 0),
          ),
          SwitchListTile(
            title: Text(LocaleKeys.devTools_slowNetwork.tr()),
            subtitle: Text(LocaleKeys.devTools_slowNetworkSubtitle.tr()),
            value: _simulator.latency >= _slowLatency,
            onChanged: (value) => setState(
              () => _simulator.latency = value ? _slowLatency : _defaultLatency,
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.add_card_rounded),
            title: Text(LocaleKeys.devTools_addBalance.tr()),
            enabled: userId != null,
            onTap: () =>
                _changeServerData(() => _server.addBalance(userId!, 500)),
          ),
          ListTile(
            leading: const Icon(Icons.money_off_rounded),
            title: Text(LocaleKeys.devTools_lowBalance.tr()),
            enabled: userId != null,
            onTap: () => _changeServerData(
              () => _server.setBalanceFils(userId!, 12 * 100),
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.restart_alt_rounded,
              color: context.colorScheme.error,
            ),
            title: Text(LocaleKeys.devTools_reset.tr()),
            onTap: () => _changeServerData(_server.reset),
          ),
        ],
      ),
    );
  }
}
