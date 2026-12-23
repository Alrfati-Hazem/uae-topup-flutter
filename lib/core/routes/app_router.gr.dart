// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i6;
import 'package:material_ui/material_ui.dart' as _i7;
import 'package:uae_topup/features/auth/presentation/pages/login_page.dart'
    as _i2;
import 'package:uae_topup/features/home/presentation/pages/home_page.dart'
    as _i1;
import 'package:uae_topup/features/top_up/domain/entities/top_up_receipt.dart'
    as _i8;
import 'package:uae_topup/features/top_up/presentation/pages/top_up_page.dart'
    as _i3;
import 'package:uae_topup/features/top_up/presentation/pages/top_up_success_page.dart'
    as _i4;
import 'package:uae_topup/features/top_up/presentation/pages/transactions_page.dart'
    as _i5;

/// generated route for
/// [_i1.HomePage]
class HomeRoute extends _i6.PageRouteInfo<void> {
  const HomeRoute({List<_i6.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomePage();
    },
  );
}

/// generated route for
/// [_i2.LoginPage]
class LoginRoute extends _i6.PageRouteInfo<void> {
  const LoginRoute({List<_i6.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i2.LoginPage());
    },
  );
}

/// generated route for
/// [_i3.TopUpPage]
class TopUpRoute extends _i6.PageRouteInfo<TopUpRouteArgs> {
  TopUpRoute({
    _i7.Key? key,
    required String beneficiaryId,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         TopUpRoute.name,
         args: TopUpRouteArgs(key: key, beneficiaryId: beneficiaryId),
         initialChildren: children,
       );

  static const String name = 'TopUpRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TopUpRouteArgs>();
      return _i6.WrappedRoute(
        child: _i3.TopUpPage(key: args.key, beneficiaryId: args.beneficiaryId),
      );
    },
  );
}

class TopUpRouteArgs {
  const TopUpRouteArgs({this.key, required this.beneficiaryId});

  final _i7.Key? key;

  final String beneficiaryId;

  @override
  String toString() {
    return 'TopUpRouteArgs{key: $key, beneficiaryId: $beneficiaryId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TopUpRouteArgs) return false;
    return key == other.key && beneficiaryId == other.beneficiaryId;
  }

  @override
  int get hashCode => key.hashCode ^ beneficiaryId.hashCode;
}

/// generated route for
/// [_i4.TopUpSuccessPage]
class TopUpSuccessRoute extends _i6.PageRouteInfo<TopUpSuccessRouteArgs> {
  TopUpSuccessRoute({
    _i7.Key? key,
    required _i8.TopUpReceipt receipt,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         TopUpSuccessRoute.name,
         args: TopUpSuccessRouteArgs(key: key, receipt: receipt),
         initialChildren: children,
       );

  static const String name = 'TopUpSuccessRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TopUpSuccessRouteArgs>();
      return _i4.TopUpSuccessPage(key: args.key, receipt: args.receipt);
    },
  );
}

class TopUpSuccessRouteArgs {
  const TopUpSuccessRouteArgs({this.key, required this.receipt});

  final _i7.Key? key;

  final _i8.TopUpReceipt receipt;

  @override
  String toString() {
    return 'TopUpSuccessRouteArgs{key: $key, receipt: $receipt}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TopUpSuccessRouteArgs) return false;
    return key == other.key && receipt == other.receipt;
  }

  @override
  int get hashCode => key.hashCode ^ receipt.hashCode;
}

/// generated route for
/// [_i5.TransactionsPage]
class TransactionsRoute extends _i6.PageRouteInfo<void> {
  const TransactionsRoute({List<_i6.PageRouteInfo>? children})
    : super(TransactionsRoute.name, initialChildren: children);

  static const String name = 'TransactionsRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i5.TransactionsPage());
    },
  );
}
