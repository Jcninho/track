enum BiologicalSex { male, female }

enum ActivityLevel { sedentary, light, moderate, active }

enum WeightGoal { lose, maintain, gain }

class GoalCalculationParams {
  final BiologicalSex sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final ActivityLevel activityLevel;
  final WeightGoal weightGoal;

  const GoalCalculationParams({
    required this.sex,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.activityLevel,
    required this.weightGoal,
  });
}

class CalculateDailyGoal {
  double call(GoalCalculationParams params) {
    if (params.weightKg <= 0 || params.heightCm <= 0 || params.age <= 0) {
      throw ArgumentError(
        'Le poids, la taille et l\'âge doivent être supérieurs à 0.',
      );
    }

    // Formule de Mifflin-St Jeor (BMR)
    final sexOffset = params.sex == BiologicalSex.male ? 5.0 : -161.0;
    final bmr = (10.0 * params.weightKg) +
        (6.25 * params.heightCm) -
        (5.0 * params.age) +
        sexOffset;

    final activityFactor = switch (params.activityLevel) {
      ActivityLevel.sedentary => 1.2,
      ActivityLevel.light => 1.375,
      ActivityLevel.moderate => 1.55,
      ActivityLevel.active => 1.725,
    };

    final tdee = bmr * activityFactor;

    final goalDelta = switch (params.weightGoal) {
      WeightGoal.lose => -400.0,
      WeightGoal.maintain => 0.0,
      WeightGoal.gain => 300.0,
    };

    final target = tdee + goalDelta;
    return target < 1200.0 ? 1200.0 : target.roundToDouble();
  }
}
