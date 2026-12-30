import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class Login {
  const Login(this._repository);

  final AuthRepository _repository;

  Future<AppUser> call({
    required String email,
    required String password,
    required String role,
  }) {
    return _repository.login(email: email, password: password, role: role);
  }
}
