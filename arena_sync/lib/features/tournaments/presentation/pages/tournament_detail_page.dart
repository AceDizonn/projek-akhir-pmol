import 'package:material_ui/material_ui.dart';

import '../../domain/entities/tournament.dart';

class TournamentDetailPage extends StatelessWidget {
  const TournamentDetailPage({super.key, required this.tournament});

  final Tournament tournament;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Turnamen')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 180,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF7250C7), Color(0xFF3A2767)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  tournament.category,
                  style: const TextStyle(
                    color: Color(0xFFD8CAFF),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  tournament.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _DetailRow(
            icon: Icons.location_on_outlined,
            label: 'Venue',
            value: tournament.venue,
          ),
          _DetailRow(
            icon: Icons.calendar_month_outlined,
            label: 'Tanggal mulai',
            value: tournament.startDate,
          ),
          _DetailRow(
            icon: Icons.grid_view_outlined,
            label: 'Format',
            value: tournament.format,
          ),
          _DetailRow(
            icon: Icons.groups_outlined,
            label: 'Kuota tim',
            value: '${tournament.registeredTeams}/${tournament.maxTeams} tim',
          ),
          const SizedBox(height: 12),
          Text(
            tournament.remainingSlots > 0
                ? 'Tersisa ${tournament.remainingSlots} slot tim'
                : 'Kuota tim sudah penuh',
            style: TextStyle(
              color: tournament.remainingSlots > 0
                  ? const Color(0xFF62D4A3)
                  : Colors.orangeAccent,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: tournament.remainingSlots == 0
                ? null
                : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Formulir pendaftaran tim akan dibuat pada tahap berikutnya',
                        ),
                      ),
                    );
                  },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            icon: const Icon(Icons.app_registration),
            label: const Text('Daftar Tim'),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2E2E42)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFA98BEA)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.white54)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
