abstract class AuthEvent {
  const AuthEvent();
}

class CheckSessionEvent extends AuthEvent {
  const CheckSessionEvent();
}

class LoginEvent extends AuthEvent {
  const LoginEvent({
    required this.email,
    required this.password,
    required this.role,
  });

  final String email;
  final String password;
  final String role;
}

class RegisterEvent extends AuthEvent {
  const RegisterEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  final String name;
  final String email;
  final String password;
  final String role;
}

class LogoutEvent extends AuthEvent {
  const LogoutEvent();
}
