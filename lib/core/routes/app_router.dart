import 'package:auto_route/auto_route.dart';

import '../services/auth_session.dart';
import 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthSession _session;

  AppRouter(this._session);

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRouteGuard> get guards => [
    AutoRouteGuard.simple(
      (resolver, _) => resolver.next(
        _session.isSignedIn || resolver.routeName == LoginRoute.name,
      ),
    ),
  ];

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoginRoute.page, initial: !_session.isSignedIn),
    AutoRoute(page: HomeRoute.page, initial: _session.isSignedIn),
    AutoRoute(page: TopUpRoute.page),
    AutoRoute(page: TopUpSuccessRoute.page),
    AutoRoute(page: TransactionsRoute.page),
  ];
}
