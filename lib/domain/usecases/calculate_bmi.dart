enum BmiCategory {
  underweight('Insuffisance pondérale', '📉'),
  normal('Corpulence normale', '✅'),
  overweight('Surpoids', '⚠️'),
  obese('Obésité', '🚨');

  final String label;
  final String emoji;
  const BmiCategory(this.label, this.emoji);
}

class BmiResult {
  final double bmi;
  final BmiCategory category;
  final double minHealthyWeightKg;
  final double maxHealthyWeightKg;

  const BmiResult({
    required this.bmi,
    required this.category,
    required this.minHealthyWeightKg,
    required this.maxHealthyWeightKg,
  });
}

class CalculateBmi {
  BmiResult call({
    required double weightKg,
    required double heightCm,
  }) {
    if (weightKg <= 0 || heightCm <= 0) {
      throw ArgumentError('Le poids et la taille doivent être supérieurs à 0.');
    }

    final heightMeters = heightCm / 100.0;
    final rawBmi = weightKg / (heightMeters * heightMeters);
    final bmi = double.parse(rawBmi.toStringAsFixed(1));

    final BmiCategory category;
    if (bmi < 18.5) {
      category = BmiCategory.underweight;
    } else if (bmi < 25.0) {
      category = BmiCategory.normal;
    } else if (bmi < 30.0) {
      category = BmiCategory.overweight;
    } else {
      category = BmiCategory.obese;
    }

    final minHealthy = 18.5 * (heightMeters * heightMeters);
    final maxHealthy = 24.9 * (heightMeters * heightMeters);

    return BmiResult(
      bmi: bmi,
      category: category,
      minHealthyWeightKg: double.parse(minHealthy.toStringAsFixed(1)),
      maxHealthyWeightKg: double.parse(maxHealthy.toStringAsFixed(1)),
    );
  }
}
