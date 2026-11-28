import 'package:drift/drift.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/usecases/calculate_daily_goal.dart';
import '../datasources/local/app_database.dart';

extension UserProfileRowMapper on UserProfilesTableData {
  UserProfileEntity toEntity() {
    final parsedSex = switch (sex) {
      'female' => BiologicalSex.female,
      _ => BiologicalSex.male,
    };

    final parsedActivity = switch (activityLevel) {
      'sedentary' => ActivityLevel.sedentary,
      'moderate' => ActivityLevel.moderate,
      'active' => ActivityLevel.active,
      _ => ActivityLevel.light,
    };

    final parsedGoal = switch (weightGoal) {
      'lose' => WeightGoal.lose,
      'gain' => WeightGoal.gain,
      _ => WeightGoal.maintain,
    };

    return UserProfileEntity(
      sex: parsedSex,
      age: age,
      weightKg: weightKg,
      heightCm: heightCm,
      activityLevel: parsedActivity,
      weightGoal: parsedGoal,
      customDailyGoalKcal: customDailyGoalKcal,
      updatedAt: updatedAt,
    );
  }
}

extension UserProfileEntityMapper on UserProfileEntity {
  UserProfilesTableCompanion toCompanion({int id = 1}) {
    final sexCode = switch (sex) {
      BiologicalSex.female => 'female',
      BiologicalSex.male => 'male',
    };

    final activityCode = switch (activityLevel) {
      ActivityLevel.sedentary => 'sedentary',
      ActivityLevel.light => 'light',
      ActivityLevel.moderate => 'moderate',
      ActivityLevel.active => 'active',
    };

    final goalCode = switch (weightGoal) {
      WeightGoal.lose => 'lose',
      WeightGoal.maintain => 'maintain',
      WeightGoal.gain => 'gain',
    };

    return UserProfilesTableCompanion(
      id: Value(id),
      sex: Value(sexCode),
      age: Value(age),
      weightKg: Value(weightKg),
      heightCm: Value(heightCm),
      activityLevel: Value(activityCode),
      weightGoal: Value(goalCode),
      customDailyGoalKcal: Value(customDailyGoalKcal),
      updatedAt: Value(updatedAt ?? DateTime.now()),
    );
  }
}
