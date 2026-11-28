
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'settings_and_water_dao.g.dart';

@DriftAccessor(tables: [DailySettingsTable, WaterLogsTable])
class SettingsAndWaterDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsAndWaterDaoMixin {
  SettingsAndWaterDao(super.db);

  Stream<DailySettingsTableData?> watchSettingsRow() {
    final query = select(dailySettingsTable)..where((t) => t.id.equals(1));
    return query.watchSingleOrNull();
  }

  Stream<WaterLogsTableData?> watchWaterRowForDay(DateTime dayKey) {
    final query = select(waterLogsTable)
      ..where((t) => t.dayDate.equals(dayKey));
    return query.watchSingleOrNull();
  }

  Future<void> upsertDailyGoal(double kcal) async {
    await into(dailySettingsTable).insertOnConflictUpdate(
      DailySettingsTableCompanion(
        id: const Value(1),
        dailyGoalKcal: Value(kcal),
      ),
    );
  }

  Future<void> upsertHydrationSettings({
    required int targetGlasses,
    required int glassVolumeMl,
  }) async {
    await into(dailySettingsTable).insertOnConflictUpdate(
      DailySettingsTableCompanion(
        id: const Value(1),
        waterTargetGlasses: Value(targetGlasses),
        glassVolumeMl: Value(glassVolumeMl),
      ),
    );
  }

  Future<void> upsertWaterForDay(DateTime dayKey, int glasses) async {
    await into(waterLogsTable).insertOnConflictUpdate(
      WaterLogsTableCompanion.insert(
        dayDate: dayKey,
        glasses: Value(glasses),
      ),
    );
  }
}
