// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_and_water_dao.dart';

// ignore_for_file: type=lint
mixin _$SettingsAndWaterDaoMixin on DatabaseAccessor<AppDatabase> {
  $DailySettingsTableTable get dailySettingsTable =>
      attachedDatabase.dailySettingsTable;
  $WaterLogsTableTable get waterLogsTable => attachedDatabase.waterLogsTable;
  SettingsAndWaterDaoManager get managers => SettingsAndWaterDaoManager(this);
}

class SettingsAndWaterDaoManager {
  final _$SettingsAndWaterDaoMixin _db;
  SettingsAndWaterDaoManager(this._db);
  $$DailySettingsTableTableTableManager get dailySettingsTable =>
      $$DailySettingsTableTableTableManager(
        _db.attachedDatabase,
        _db.dailySettingsTable,
      );
  $$WaterLogsTableTableTableManager get waterLogsTable =>
      $$WaterLogsTableTableTableManager(
        _db.attachedDatabase,
        _db.waterLogsTable,
      );
}
