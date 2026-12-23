import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import '../config/app_config.dart';
import '../network/mock/network_simulator.dart';

abstract class ConnectivityService {
  Future<bool> get isOnline;

  Stream<bool> get onStatusChange;
}

@LazySingleton(as: ConnectivityService)
class ConnectivityServiceImpl implements ConnectivityService {
  final InternetConnection _internetConnection;
  final NetworkSimulator _networkSimulator;
  final AppConfig _config;

  ConnectivityServiceImpl(
    this._internetConnection,
    this._networkSimulator,
    this._config,
  );

  bool get _isSimulatedOffline =>
      _config.usesMockApi && _networkSimulator.isOffline;

  @override
  Future<bool> get isOnline async {
    if (_isSimulatedOffline) return false;
    return _internetConnection.hasInternetAccess;
  }

  @override
  Stream<bool> get onStatusChange {
    late StreamController<bool> controller;
    final subscriptions = <StreamSubscription<Object?>>[];
    var hasInternet = true;
    bool? lastEmitted;

    void emit() {
      final online = hasInternet && !_isSimulatedOffline;
      if (online == lastEmitted) return;
      lastEmitted = online;
      controller.add(online);
    }

    controller = StreamController<bool>(
      onListen: () {
        subscriptions
          ..add(
            _internetConnection.onStatusChange.listen((status) {
              hasInternet = status == InternetStatus.connected;
              emit();
            }),
          )
          ..add(_networkSimulator.onOfflineChanged.listen((_) => emit()));
      },
      onCancel: () async {
        for (final subscription in subscriptions) {
          await subscription.cancel();
        }
      },
    );
    return controller.stream;
  }
}
