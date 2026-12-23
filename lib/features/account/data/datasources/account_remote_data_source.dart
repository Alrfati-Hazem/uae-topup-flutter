import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/clients/top_up_client.dart';
import '../models/responses/user_response.dart';

abstract class AccountRemoteDataSource {
  Future<ApiResult<UserResponse>> getUser();
}

@LazySingleton(as: AccountRemoteDataSource)
class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final TopUpClient _topUpClient;

  AccountRemoteDataSourceImpl(this._topUpClient);

  @override
  Future<ApiResult<UserResponse>> getUser() => apiHandler(_topUpClient.getMe);
}
