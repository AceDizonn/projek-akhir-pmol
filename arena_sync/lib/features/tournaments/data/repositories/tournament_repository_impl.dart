import '../../domain/entities/tournament.dart';
import '../../domain/repositories/tournament_repository.dart';
import '../datasources/local_tournament_data_source.dart';

class TournamentRepositoryImpl implements TournamentRepository {
  TournamentRepositoryImpl(this._dataSource);

  final LocalTournamentDataSource _dataSource;

  @override
  Future<List<Tournament>> getTournaments() {
    return _dataSource.getTournaments();
  }
}
