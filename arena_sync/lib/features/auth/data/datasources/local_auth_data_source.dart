import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/entities/user_role.dart';

class LocalAuthDataSource {
  static const _nameKey = 'arena_sync_user_name';
  static const _emailKey = 'arena_sync_user_email';
  static const _roleKey = 'arena_sync_user_role';

  Future<AppUser?> getCurrentUser() async {
    final preferences = await SharedPreferences.getInstance();
    final email = preferences.getString(_emailKey);
    if (email == null || email.isEmpty) {
      return null;
    }

    final roleName = preferences.getString(_roleKey);
    final role = roleName == 'organizer'
        ? UserRole.organizer
        : UserRole.participant;

    return AppUser(
      name: preferences.getString(_nameKey) ?? 'ArenaSync User',
      email: email,
      role: role,
    );
  }

  Future<AppUser> login({
    required String email,
    required String password,
    required String role,
  }) async {
    if (!email.contains('@') || password.length < 6) {
      throw ArgumentError('Email atau kata sandi tidak valid');
    }

    final preferences = await SharedPreferences.getInstance();
    final name = preferences.getString(_nameKey);

    await preferences.setString(_emailKey, email.trim());
    await preferences.setString(_roleKey, role);

    return AppUser(
      name: name?.isNotEmpty == true ? name! : email.split('@').first,
      email: email.trim(),
      role: role == 'organizer' ? UserRole.organizer : UserRole.participant,
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    if (name.trim().isEmpty) {
      throw ArgumentError('Nama tidak boleh kosong');
    }
    if (!email.contains('@') || password.length < 6) {
      throw ArgumentError('Email atau kata sandi tidak valid');
    }

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_nameKey, name.trim());
    await preferences.setString(_emailKey, email.trim());
    await preferences.setString(_roleKey, role);
  }

  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_emailKey);
    await preferences.remove(_roleKey);
  }
}
