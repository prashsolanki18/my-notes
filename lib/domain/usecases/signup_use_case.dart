import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository _repository;

  SignupUseCase(this._repository);

  Future<UserEntity> execute(String email, String password) {
    return _repository.signup(email, password);
  }
}
