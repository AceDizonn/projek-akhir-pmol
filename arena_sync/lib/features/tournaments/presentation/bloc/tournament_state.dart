import '../../domain/entities/tournament.dart';

abstract class TournamentState {
  const TournamentState();
}

class TournamentInitial extends TournamentState {
  const TournamentInitial();
}

class TournamentLoading extends TournamentState {
  const TournamentLoading();
}

class TournamentLoaded extends TournamentState {
  const TournamentLoaded(this.tournaments);

  final List<Tournament> tournaments;
}

class TournamentError extends TournamentState {
  const TournamentError(this.message);

  final String message;
}
