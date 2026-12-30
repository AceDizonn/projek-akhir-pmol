import '../entities/tournament.dart';

abstract class TournamentRepository {
  Future<List<Tournament>> getTournaments();
}
