import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this.getCurrentUser,
    required this.login,
    required this.register,
    required this.logout,
  }) : super(const AuthInitial()) {
    on<CheckSessionEvent>(_onCheckSession);
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<LogoutEvent>(_onLogout);
  }

  final GetCurrentUser getCurrentUser;
  final Login login;
  final Register register;
  final Logout logout;

  Future<void> _onCheckSession(
    CheckSessionEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final user = await getCurrentUser();
    emit(user == null ? const Unauthenticated() : Authenticated(user));
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final user = await login(
        email: event.email,
        password: event.password,
        role: event.role,
      );
      emit(Authenticated(user));
    } catch (error) {
      emit(AuthError(_message(error)));
    }
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      await register(
        name: event.name,
        email: event.email,
        password: event.password,
        role: event.role,
      );
      final user = await login(
        email: event.email,
        password: event.password,
        role: event.role,
      );
      emit(Authenticated(user));
    } catch (error) {
      emit(AuthError(_message(error)));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    await logout();
    emit(const Unauthenticated());
  }

  String _message(Object error) {
    if (error is ArgumentError) {
      return error.message?.toString() ?? 'Data tidak valid';
    }
    return 'Terjadi kesalahan autentikasi';
  }
}
