import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../account/domain/entities/user.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class SignInUseCase {
  final AuthRepository _authRepository;

  SignInUseCase(this._authRepository);

  Future<ApiResult<User>> call({
    required String phoneNumber,
    required String password,
  }) => _authRepository.signIn(phoneNumber: phoneNumber, password: password);
}
