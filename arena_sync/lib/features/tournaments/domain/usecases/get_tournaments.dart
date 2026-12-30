import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

class GetTournaments {
  const GetTournaments(this._repository);

  final TournamentRepository _repository;

  Future<List<Tournament>> call() => _repository.getTournaments();
}
