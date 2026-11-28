import 'package:material_ui/material_ui.dart';
import '../../core/utils/date_utils.dart';
import '../../domain/entities/daily_history_point.dart';
import '../../domain/usecases/watch_weekly_history.dart';
import '../theme/app_theme.dart';

class WeeklyStatsPage extends StatelessWidget {
  final WatchWeeklyHistory watchWeeklyHistory;
  final DateTime anchorDate;
  final double dailyGoalKcal;

  const WeeklyStatsPage({
    super.key,
    required this.watchWeeklyHistory,
    required this.anchorDate,
    required this.dailyGoalKcal,
  });

  static const _shortDays = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<DailyHistoryPoint>>(
      stream: watchWeeklyHistory(endDate: anchorDate, days: 7),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Erreur lors du chargement de l\'historique : ${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.danger),
              ),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final points = snapshot.data!;
        final totalKcal =
        points.fold<double>(0, (sum, p) => sum + p.consumedKcal);
        final avgKcal = points.isEmpty ? 0.0 : totalKcal / points.length;
        final totalMeals =
        points.fold<int>(0, (sum, p) => sum + p.mealCount);
        final maxKcal = points.fold<double>(
          dailyGoalKcal <= 0 ? 1500.0 : dailyGoalKcal,
              (maxVal, p) => p.consumedKcal > maxVal ? p.consumedKcal : maxVal,
        );

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatMiniCard(
                    emoji: '📊',
                    label: 'Moyenne / jour',
                    value: '${avgKcal.round()} kcal',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatMiniCard(
                    emoji: '🔥',
                    label: 'Total 7 jours',
                    value: '${totalKcal.round()} kcal',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatMiniCard(
                    emoji: '🍽️',
                    label: 'Repas loggés',
                    value: '$totalMeals',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Évolution sur 7 jours',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Objectif journalier de référence : ${dailyGoalKcal.round()} kcal',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...points.map((point) {
                      final normalized = normalizeDay(point.date);
                      final dayLabel = _shortDays[normalized.weekday - 1];
                      final dateLabel =
                          '$dayLabel ${normalized.day}/${normalized.month}';
                      final ratio = maxKcal <= 0
                          ? 0.0
                          : (point.consumedKcal / maxKcal).clamp(0.0, 1.0);
                      final overGoal =
                          dailyGoalKcal > 0 && point.consumedKcal > dailyGoalKcal;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  dateLabel,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${point.consumedKcal.round()} kcal • ${point.mealCount} repas',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: overGoal
                                        ? AppColors.danger
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 10,
                                backgroundColor: AppColors.background,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  overGoal ? AppColors.danger : AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatMiniCard extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;

  const _StatMiniCard({
    required this.emoji,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
