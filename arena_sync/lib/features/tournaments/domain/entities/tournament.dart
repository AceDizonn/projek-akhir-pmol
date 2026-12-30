class Tournament {
  const Tournament({
    required this.id,
    required this.title,
    required this.category,
    required this.venue,
    required this.startDate,
    required this.registeredTeams,
    required this.maxTeams,
    required this.format,
  });

  final int id;
  final String title;
  final String category;
  final String venue;
  final String startDate;
  final int registeredTeams;
  final int maxTeams;
  final String format;

  int get remainingSlots => maxTeams - registeredTeams;
}
