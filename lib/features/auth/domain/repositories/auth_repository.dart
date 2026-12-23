import '../../../../core/network/api_result.dart';
import '../../../account/domain/entities/user.dart';

abstract class AuthRepository {
  Future<ApiResult<User>> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<void> signOut();
}
