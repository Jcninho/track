class DailySettingsEntity {
  final double dailyGoalKcal;
  final int waterTargetGlasses;
  final int glassVolumeMl;

  const DailySettingsEntity({
    required this.dailyGoalKcal,
    this.waterTargetGlasses = 8,
    this.glassVolumeMl = 250,
  });
}
