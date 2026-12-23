import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/clients/top_up_client.dart';
import '../models/requests/sign_in_request.dart';
import '../models/responses/session_response.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResult<SessionResponse>> signIn(SignInRequest request);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final TopUpClient _topUpClient;

  AuthRemoteDataSourceImpl(this._topUpClient);

  @override
  Future<ApiResult<SessionResponse>> signIn(SignInRequest request) =>
      apiHandler(() => _topUpClient.signIn(request));
}
