import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/data/datasources/local_auth_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/domain/usecases/login.dart';
import 'features/auth/domain/usecases/logout.dart';
import 'features/auth/domain/usecases/register.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'features/auth/presentation/pages/splash_page.dart';

void main() {
  runApp(const ArenaSyncApp());
}

class ArenaSyncApp extends StatelessWidget {
  const ArenaSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dataSource = LocalAuthDataSource();
    final repository = AuthRepositoryImpl(dataSource);

    return RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => AuthBloc(
          getCurrentUser: GetCurrentUser(repository),
          login: Login(repository),
          register: Register(repository),
          logout: Logout(repository),
        )..add(const CheckSessionEvent()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ArenaSync AI',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6C43B8),
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF10101A),
          ),
          home: const SplashPage(),
        ),
      ),
    );
  }
}
