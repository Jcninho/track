import 'dart:async';
import '../entities/daily_settings_entity.dart';
import '../entities/meal_entry_entity.dart';
import '../repositories/meal_repository.dart';
import '../repositories/settings_repository.dart';

class DailySummary {
  final double goalKcal;
  final double consumedKcal;
  final double remainingKcal;
  final double proteinGrams;
  final double carbsGrams;
  final double fatGrams;
  final int waterGlasses;
  final int waterTargetGlasses;
  final int glassVolumeMl;
  final List<MealEntryEntity> meals;

  const DailySummary({
    required this.goalKcal,
    required this.consumedKcal,
    required this.remainingKcal,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.waterGlasses,
    this.waterTargetGlasses = 8,
    this.glassVolumeMl = 250,
    required this.meals,
  });
}

class WatchDailySummary {
  final MealRepository mealRepository;
  final SettingsRepository settingsRepository;

  const WatchDailySummary({
    required this.mealRepository,
    required this.settingsRepository,
  });

  Stream<DailySummary> call(DateTime date) {
    final controller = StreamController<DailySummary>();

    DailySettingsEntity? latestSettings;
    int? latestWater;
    List<MealEntryEntity>? latestMeals;

    void emitIfReady() {
      final settings = latestSettings;
      final water = latestWater;
      final meals = latestMeals;
      if (settings == null || water == null || meals == null) return;

      final consumed = meals.fold<double>(0, (sum, m) => sum + m.totalKcal);
      final protein = meals.fold<double>(0, (sum, m) => sum + m.totalProtein);
      final carbs = meals.fold<double>(0, (sum, m) => sum + m.totalCarbs);
      final fat = meals.fold<double>(0, (sum, m) => sum + m.totalFat);

      if (!controller.isClosed) {
        controller.add(
          DailySummary(
            goalKcal: settings.dailyGoalKcal,
            consumedKcal: consumed,
            remainingKcal: settings.dailyGoalKcal - consumed,
            proteinGrams: protein,
            carbsGrams: carbs,
            fatGrams: fat,
            waterGlasses: water,
            waterTargetGlasses: settings.waterTargetGlasses,
            glassVolumeMl: settings.glassVolumeMl,
            meals: meals,
          ),
        );
      }
    }

    final subSettings = settingsRepository.watchDailySettings().listen(
          (s) {
        latestSettings = s;
        emitIfReady();
      },
      onError: (Object err, StackTrace st) {
        if (!controller.isClosed) controller.addError(err, st);
      },
    );

    final subWater = settingsRepository.watchWaterGlassesForDate(date).listen(
          (w) {
        latestWater = w;
        emitIfReady();
      },
      onError: (Object err, StackTrace st) {
        if (!controller.isClosed) controller.addError(err, st);
      },
    );

    final subMeals = mealRepository.watchMealsForDate(date).listen(
          (m) {
        latestMeals = m;
        emitIfReady();
      },
      onError: (Object err, StackTrace st) {
        if (!controller.isClosed) controller.addError(err, st);
      },
    );

    controller.onCancel = () async {
      await subSettings.cancel();
      await subWater.cancel();
      await subMeals.cancel();
    };

    return controller.stream;
  }
}
