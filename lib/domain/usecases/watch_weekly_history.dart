import '../../../core/utils/date_utils.dart';
import '../entities/daily_history_point.dart';
import '../repositories/meal_repository.dart';

class WatchWeeklyHistory {
  final MealRepository mealRepository;

  const WatchWeeklyHistory(this.mealRepository);

  Stream<List<DailyHistoryPoint>> call({
    required DateTime endDate,
    int days = 7,
  }) {
    final safeDays = days <= 0 ? 7 : days;
    final endDay = normalizeDay(endDate);
    final startDay = endDay.subtract(Duration(days: safeDays - 1));

    return mealRepository
        .watchMealsInRange(startDay, endOfDay(endDay))
        .map((meals) {
      final points = <DailyHistoryPoint>[];

      for (var i = 0; i < safeDays; i++) {
        final day = startDay.add(Duration(days: i));
        final dayMeals =
        meals.where((m) => isSameCalendarDay(m.consumedAt, day)).toList();
        final consumed =
        dayMeals.fold<double>(0, (sum, item) => sum + item.totalKcal);

        points.add(
          DailyHistoryPoint(
            date: day,
            consumedKcal: consumed,
            mealCount: dayMeals.length,
          ),
        );
      }

      return points;
    });
  }
}
