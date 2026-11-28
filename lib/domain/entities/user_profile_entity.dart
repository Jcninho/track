import '../usecases/calculate_daily_goal.dart';

class UserProfileEntity {
  final BiologicalSex sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final ActivityLevel activityLevel;
  final WeightGoal weightGoal;
  final double? customDailyGoalKcal;
  final DateTime? updatedAt;

  const UserProfileEntity({
    this.sex = BiologicalSex.male,
    this.age = 28,
    this.weightKg = 70.0,
    this.heightCm = 175.0,
    this.activityLevel = ActivityLevel.light,
    this.weightGoal = WeightGoal.maintain,
    this.customDailyGoalKcal,
    this.updatedAt,
  });

  UserProfileEntity copyWith({
    BiologicalSex? sex,
    int? age,
    double? weightKg,
    double? heightCm,
    ActivityLevel? activityLevel,
    WeightGoal? weightGoal,
    double? customDailyGoalKcal,
    bool clearCustomGoal = false,
    DateTime? updatedAt,
  }) {
    return UserProfileEntity(
      sex: sex ?? this.sex,
      age: age ?? this.age,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      activityLevel: activityLevel ?? this.activityLevel,
      weightGoal: weightGoal ?? this.weightGoal,
      customDailyGoalKcal:
      clearCustomGoal ? null : (customDailyGoalKcal ?? this.customDailyGoalKcal),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
