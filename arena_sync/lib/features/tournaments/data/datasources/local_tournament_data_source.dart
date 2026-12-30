import '../../domain/entities/tournament.dart';

class LocalTournamentDataSource {
  Future<List<Tournament>> getTournaments() async {
    return const [
      Tournament(
        id: 1,
        title: 'Purwokerto Mobile Legends Cup',
        category: 'Mobile Legends',
        venue: 'GOR Satria Convention Hall',
        startDate: '18 Jan 2027',
        registeredTeams: 12,
        maxTeams: 16,
        format: 'Knockout',
      ),
      Tournament(
        id: 2,
        title: 'Arena Futsal Nasional Open',
        category: 'Futsal',
        venue: 'Indoor Arena Purwokerto',
        startDate: '21 Jan 2027',
        registeredTeams: 8,
        maxTeams: 12,
        format: 'Fase Grup',
      ),
      Tournament(
        id: 3,
        title: 'PUBG Mobile Weekend Clash',
        category: 'PUBG Mobile',
        venue: 'Amikom Esports Center',
        startDate: '27 Jan 2027',
        registeredTeams: 20,
        maxTeams: 24,
        format: 'Fase Grup',
      ),
      Tournament(
        id: 4,
        title: 'Basket 3x3 Community League',
        category: 'Basket',
        venue: 'Lapangan Universitas',
        startDate: '02 Feb 2027',
        registeredTeams: 10,
        maxTeams: 16,
        format: 'Knockout',
      ),
    ];
  }
}
