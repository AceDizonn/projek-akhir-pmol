import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/tournament.dart';
import '../bloc/tournament_bloc.dart';
import '../bloc/tournament_state.dart';
import 'tournament_detail_page.dart';

class TournamentListPage extends StatefulWidget {
  const TournamentListPage({super.key, required this.isOrganizer});

  final bool isOrganizer;

  @override
  State<TournamentListPage> createState() => _TournamentListPageState();
}

class _TournamentListPageState extends State<TournamentListPage> {
  String _category = 'Semua';

  static const _categories = [
    'Semua',
    'Mobile Legends',
    'Futsal',
    'PUBG Mobile',
    'Basket',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.isOrganizer
                            ? 'Turnamen Saya'
                            : 'Turnamen Tersedia',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.isOrganizer
                            ? 'Kelola kompetisi dan peserta'
                            : 'Temukan kompetisi berikutnya',
                        style: const TextStyle(color: Colors.white54),
                      ),
                    ],
                  ),
                ),
                if (widget.isOrganizer)
                  IconButton.filled(
                    tooltip: 'Buat turnamen',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Form manajemen turnamen akan dibuat pada tahap berikutnya',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                  ),
              ],
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                final selected = category == _category;
                return ChoiceChip(
                  selected: selected,
                  label: Text(category),
                  onSelected: (_) => setState(() => _category = category),
                  selectedColor: const Color(0xFF7250C7),
                  backgroundColor: const Color(0xFF1A1A28),
                  side: BorderSide(
                    color: selected
                        ? const Color(0xFF7250C7)
                        : const Color(0xFF303044),
                  ),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.white70,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BlocBuilder<TournamentBloc, TournamentState>(
              builder: (context, state) {
                if (state is TournamentLoading || state is TournamentInitial) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is TournamentError) {
                  return Center(child: Text(state.message));
                }
                if (state is! TournamentLoaded) {
                  return const SizedBox.shrink();
                }

                final tournaments = _category == 'Semua'
                    ? state.tournaments
                    : state.tournaments
                          .where(
                            (tournament) => tournament.category == _category,
                          )
                          .toList();

                if (tournaments.isEmpty) {
                  return const Center(
                    child: Text('Belum ada turnamen pada kategori ini'),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  itemCount: tournaments.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _TournamentCard(
                      tournament: tournaments[index],
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => TournamentDetailPage(
                              tournament: tournaments[index],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TournamentCard extends StatelessWidget {
  const _TournamentCard({required this.tournament, required this.onTap});

  final Tournament tournament;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1A1A28),
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF303044)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 78,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7250C7), Color(0xFF3A2767)],
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        tournament.category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Pendaftaran',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tournament.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 17,
                          color: Color(0xFFA98BEA),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            tournament.venue,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                          color: Color(0xFFA98BEA),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          tournament.startDate,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${tournament.remainingSlots} slot',
                          style: const TextStyle(
                            color: Color(0xFF62D4A3),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
