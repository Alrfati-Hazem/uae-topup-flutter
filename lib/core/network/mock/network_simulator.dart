import 'dart:async';

class NetworkSimulator {
  NetworkSimulator({
    this.latency = const Duration(milliseconds: 600),
    this.failureRate = 0,
  });

  Duration latency;

  double failureRate;

  bool _isOffline = false;
  final StreamController<bool> _offlineController =
      StreamController<bool>.broadcast();

  bool get isOffline => _isOffline;

  Stream<bool> get onOfflineChanged => _offlineController.stream;

  set isOffline(bool value) {
    if (_isOffline == value) return;
    _isOffline = value;
    _offlineController.add(value);
  }

  Future<void> dispose() => _offlineController.close();
}
