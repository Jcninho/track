import '../../../core/utils/date_utils.dart';
import '../../domain/entities/daily_settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local/daos/settings_and_water_dao.dart';
import '../mappers/daily_settings_mapper.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsAndWaterDao dao;

  const SettingsRepositoryImpl(this.dao);

  @override
  Stream<DailySettingsEntity> watchDailySettings() {
    return dao.watchSettingsRow().map(
          (row) =>
      row?.toEntity() ?? const DailySettingsEntity(dailyGoalKcal: 2100),
    );
  }

  @override
  Stream<int> watchWaterGlassesForDate(DateTime date) {
    return dao
        .watchWaterRowForDay(normalizeDay(date))
        .map((row) => row?.glasses ?? 0);
  }

  @override
  Future<void> updateDailyGoal(double kcal) {
    return dao.upsertDailyGoal(kcal);
  }

  @override
  Future<void> updateHydrationSettings({
    required int targetGlasses,
    required int glassVolumeMl,
  }) {
    return dao.upsertHydrationSettings(
      targetGlasses: targetGlasses < 1 ? 1 : targetGlasses,
      glassVolumeMl: glassVolumeMl < 50 ? 250 : glassVolumeMl,
    );
  }

  @override
  Future<void> updateWaterGlasses(DateTime date, int glasses) {
    return dao.upsertWaterForDay(
      normalizeDay(date),
      glasses < 0 ? 0 : glasses,
    );
  }
}
