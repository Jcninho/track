import '../entities/daily_settings_entity.dart';

abstract class SettingsRepository {
  Stream<DailySettingsEntity> watchDailySettings();
  Stream<int> watchWaterGlassesForDate(DateTime date);
  Future<void> updateDailyGoal(double kcal);
  Future<void> updateHydrationSettings({
    required int targetGlasses,
    required int glassVolumeMl,
  });
  Future<void> updateWaterGlasses(DateTime date, int glasses);
}
