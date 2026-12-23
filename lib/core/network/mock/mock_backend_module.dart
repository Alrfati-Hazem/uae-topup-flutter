import 'package:injectable/injectable.dart';

import 'fake_top_up_server.dart';
import 'mock_api_interceptor.dart';
import 'network_simulator.dart';

@module
abstract class MockBackendModule {
  @lazySingleton
  FakeTopUpServer get fakeTopUpServer => FakeTopUpServer();

  @lazySingleton
  NetworkSimulator get networkSimulator => NetworkSimulator();

  @lazySingleton
  MockApiInterceptor mockApiInterceptor(
    FakeTopUpServer server,
    NetworkSimulator simulator,
  ) => MockApiInterceptor(server, simulator);
}
