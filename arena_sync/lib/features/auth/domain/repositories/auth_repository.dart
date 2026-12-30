import '../entities/app_user.dart';

abstract class AuthRepository {
  Future<AppUser?> getCurrentUser();

  Future<AppUser> login({
    required String email,
    required String password,
    required String role,
  });

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
  });

  Future<void> logout();
}
