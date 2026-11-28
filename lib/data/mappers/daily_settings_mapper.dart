import '../../domain/entities/daily_settings_entity.dart';
import '../datasources/local/app_database.dart';

extension DailySettingsRowMapper on DailySettingsTableData {
  DailySettingsEntity toEntity() {
    return DailySettingsEntity(
      dailyGoalKcal: dailyGoalKcal,
      waterTargetGlasses: waterTargetGlasses,
      glassVolumeMl: glassVolumeMl,
    );
  }
}
