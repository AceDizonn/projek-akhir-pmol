import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_tournaments.dart';
import 'tournament_event.dart';
import 'tournament_state.dart';

class TournamentBloc extends Bloc<TournamentEvent, TournamentState> {
  TournamentBloc({required this.getTournaments})
    : super(const TournamentInitial()) {
    on<LoadTournamentsEvent>(_onLoadTournaments);
  }

  final GetTournaments getTournaments;

  Future<void> _onLoadTournaments(
    LoadTournamentsEvent event,
    Emitter<TournamentState> emit,
  ) async {
    emit(const TournamentLoading());
    try {
      final tournaments = await getTournaments();
      emit(TournamentLoaded(tournaments));
    } catch (_) {
      emit(const TournamentError('Gagal memuat daftar turnamen'));
    }
  }
}
