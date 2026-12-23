import '../../../../core/network/api_result.dart';
import '../entities/user.dart';

abstract class AccountRepository {
  Future<ApiResult<User>> getUser();
}
