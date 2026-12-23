import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../entities/user.dart';
import '../repositories/account_repository.dart';

@lazySingleton
class GetUserUseCase {
  final AccountRepository _accountRepository;

  GetUserUseCase(this._accountRepository);

  Future<ApiResult<User>> call() => _accountRepository.getUser();
}
