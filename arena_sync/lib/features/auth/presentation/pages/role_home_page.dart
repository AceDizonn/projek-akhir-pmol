import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/entities/user_role.dart';
import '../../../tournaments/data/datasources/local_tournament_data_source.dart';
import '../../../tournaments/data/repositories/tournament_repository_impl.dart';
import '../../../tournaments/domain/usecases/get_tournaments.dart';
import '../../../tournaments/presentation/bloc/tournament_bloc.dart';
import '../../../tournaments/presentation/bloc/tournament_event.dart';
import '../../../tournaments/presentation/pages/tournament_list_page.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import 'auth_page.dart';

class RoleHomePage extends StatefulWidget {
  const RoleHomePage({super.key, required this.user});

  final AppUser user;

  @override
  State<RoleHomePage> createState() => _RoleHomePageState();
}

class _RoleHomePageState extends State<RoleHomePage> {
  int _selectedIndex = 0;
  late final TournamentBloc _tournamentBloc;

  @override
  void initState() {
    super.initState();
    final repository = TournamentRepositoryImpl(LocalTournamentDataSource());
    _tournamentBloc = TournamentBloc(getTournaments: GetTournaments(repository))
      ..add(const LoadTournamentsEvent());
  }

  @override
  void dispose() {
    _tournamentBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOrganizer = widget.user.role == UserRole.organizer;
    final pages = isOrganizer
        ? [
            TournamentListPage(isOrganizer: true),
            const _PlaceholderPage(
              title: 'Bagan Pertandingan',
              icon: Icons.account_tree_outlined,
              message: 'Bracket interaktif akan ditambahkan selanjutnya.',
            ),
            const _PlaceholderPage(
              title: 'AI Auto-Rescheduler',
              icon: Icons.auto_awesome_outlined,
              message: 'Penjadwalan ulang otomatis akan ditambahkan kemudian.',
            ),
            _AccountPage(user: widget.user),
          ]
        : [
            const TournamentListPage(isOrganizer: false),
            const _PlaceholderPage(
              title: 'Jadwal Saya',
              icon: Icons.event_available_outlined,
              message: 'Jadwal tim Anda akan ditampilkan di sini.',
            ),
            _AccountPage(user: widget.user),
          ];

    final destinations = isOrganizer
        ? const [
            NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined),
              label: 'Turnamen',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_tree_outlined),
              label: 'Bagan',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              label: 'AI Jadwal',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'Akun',
            ),
          ]
        : const [
            NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined),
              label: 'Turnamen',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_available_outlined),
              label: 'Jadwal Saya',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'Akun',
            ),
          ];

    return BlocProvider.value(
      value: _tournamentBloc,
      child: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: destinations,
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 72, color: const Color(0xFFA98BEA)),
              const SizedBox(height: 18),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(message, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountPage extends StatelessWidget {
  const _AccountPage({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final isOrganizer = user.role == UserRole.organizer;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Profil & Sinkronisasi',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A28),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF303044)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color(0xFF7250C7),
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : 'A',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(user.email, style: const TextStyle(color: Colors.white54)),
                const SizedBox(height: 10),
                Chip(
                  label: Text(isOrganizer ? 'Organizer' : 'Participant'),
                  backgroundColor: const Color(0xFF7250C7),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.cloud_off_outlined, color: Colors.orangeAccent),
            title: Text('Mode Lokal'),
            subtitle: Text('Sinkronisasi backend belum aktif'),
          ),
          FilledButton.tonalIcon(
            onPressed: () {
              context.read<AuthBloc>().add(const LogoutEvent());
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const AuthPage()),
                (_) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
