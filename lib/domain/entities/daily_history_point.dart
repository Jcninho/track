class DailyHistoryPoint {
  final DateTime date;
  final double consumedKcal;
  final int mealCount;

  const DailyHistoryPoint({
    required this.date,
    required this.consumedKcal,
    required this.mealCount,
  });
}
