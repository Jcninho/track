import 'package:material_ui/material_ui.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/usecases/calculate_bmi.dart';
import '../../domain/usecases/calculate_daily_goal.dart';
import '../theme/app_theme.dart';

class GoalCalculatorPage extends StatefulWidget {
  final UserProfileEntity initialProfile;
  final double currentGoalKcal;
  final CalculateBmi calculateBmi;
  final CalculateDailyGoal calculateDailyGoal;
  final Future<void> Function({
  required UserProfileEntity profile,
  required double effectiveGoalKcal,
  }) onSaveProfileAndGoal;

  const GoalCalculatorPage({
    super.key,
    required this.initialProfile,
    required this.currentGoalKcal,
    required this.calculateBmi,
    required this.calculateDailyGoal,
    required this.onSaveProfileAndGoal,
  });

  @override
  State<GoalCalculatorPage> createState() => _GoalCalculatorPageState();
}

class _GoalCalculatorPageState extends State<GoalCalculatorPage> {
  late BiologicalSex _sex;
  late ActivityLevel _activityLevel;
  late WeightGoal _weightGoal;

  late final TextEditingController _ageCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _heightCtrl;
  late final TextEditingController _customGoalCtrl;

  bool _useCustomGoal = false;
  bool _isSaving = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _sex = p.sex;
    _activityLevel = p.activityLevel;
    _weightGoal = p.weightGoal;
    _useCustomGoal = p.customDailyGoalKcal != null;

    _ageCtrl = TextEditingController(text: p.age.toString());
    _weightCtrl = TextEditingController(text: p.weightKg.toString());
    _heightCtrl = TextEditingController(text: p.heightCm.toString());
    _customGoalCtrl = TextEditingController(
      text: (p.customDailyGoalKcal ?? widget.currentGoalKcal).round().toString(),
    );
  }

  @override
  void dispose() {
    _ageCtrl.dispose();
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    _customGoalCtrl.dispose();
    super.dispose();
  }

  double _parseDouble(String raw, double fallback) {
    return double.tryParse(raw.replaceAll(',', '.').trim()) ?? fallback;
  }

  int _parseInt(String raw, int fallback) {
    return int.tryParse(raw.trim()) ?? fallback;
  }

  Future<void> _save({
    required UserProfileEntity builtProfile,
    required double calculatedGoal,
  }) async {
    setState(() {
      _isSaving = true;
      _statusMessage = null;
    });

    final customVal = _parseDouble(_customGoalCtrl.text, calculatedGoal);
    final effectiveGoal = _useCustomGoal && customVal >= 1000
        ? customVal.roundToDouble()
        : calculatedGoal;

    final profileToSave = builtProfile.copyWith(
      customDailyGoalKcal: _useCustomGoal ? effectiveGoal : null,
      clearCustomGoal: !_useCustomGoal,
      updatedAt: DateTime.now(),
    );

    try {
      await widget.onSaveProfileAndGoal(
        profile: profileToSave,
        effectiveGoalKcal: effectiveGoal,
      );
      if (mounted) {
        setState(() {
          _isSaving = false;
          _statusMessage =
          'Profil et objectif (${effectiveGoal.round()} kcal/j) enregistrés.';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _statusMessage = 'Erreur : $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final age = _parseInt(_ageCtrl.text, 28);
    final weight = _parseDouble(_weightCtrl.text, 70);
    final height = _parseDouble(_heightCtrl.text, 175);

    BmiResult? bmiResult;
    double calculatedGoal = widget.currentGoalKcal;

    if (age > 0 && weight > 0 && height > 0) {
      try {
        bmiResult = widget.calculateBmi(weightKg: weight, heightCm: height);
        calculatedGoal = widget.calculateDailyGoal(
          GoalCalculationParams(
            sex: _sex,
            age: age,
            weightKg: weight,
            heightCm: height,
            activityLevel: _activityLevel,
            weightGoal: _weightGoal,
          ),
        );
      } catch (_) {
        bmiResult = null;
      }
    }

    final customVal = _parseDouble(_customGoalCtrl.text, calculatedGoal);
    final previewGoal = _useCustomGoal && customVal >= 1000
        ? customVal.roundToDouble()
        : calculatedGoal;

    final currentProfile = UserProfileEntity(
      sex: _sex,
      age: age > 0 ? age : 28,
      weightKg: weight > 0 ? weight : 70,
      heightCm: height > 0 ? height : 175,
      activityLevel: _activityLevel,
      weightGoal: _weightGoal,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: [
        if (bmiResult != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          '⚖️ Indice de Masse Corporelle (IMC)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${bmiResult.category.emoji} ${bmiResult.category.label}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'IMC : ${bmiResult.bmi.toStringAsFixed(1)} kg/m²',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Zone de poids santé estimée : ${bmiResult.minHealthyWeightKg} kg – ${bmiResult.maxHealthyWeightKg} kg',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '👤 Profil & mensurations',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<BiologicalSex>(
                  segments: const [
                    ButtonSegment(
                      value: BiologicalSex.male,
                      label: Text('👨 Homme'),
                    ),
                    ButtonSegment(
                      value: BiologicalSex.female,
                      label: Text('👩 Femme'),
                    ),
                  ],
                  selected: {_sex},
                  onSelectionChanged: (v) => setState(() => _sex = v.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _ageCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Âge',
                    suffixText: 'ans',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _weightCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Poids',
                          suffixText: 'kg',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _heightCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Taille',
                          suffixText: 'cm',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<ActivityLevel>(
                  initialValue: _activityLevel,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Niveau d\'activité',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: ActivityLevel.sedentary,
                      child: Text('🪑 Sédentaire'),
                    ),
                    DropdownMenuItem(
                      value: ActivityLevel.light,
                      child: Text('🚶 Légèrement actif'),
                    ),
                    DropdownMenuItem(
                      value: ActivityLevel.moderate,
                      child: Text('🏃 Modérément actif'),
                    ),
                    DropdownMenuItem(
                      value: ActivityLevel.active,
                      child: Text('🏋️ Très actif'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _activityLevel = v);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<WeightGoal>(
                  initialValue: _weightGoal,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Objectif de poids',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: WeightGoal.lose,
                      child: Text('📉 Perte de poids (-400 kcal)'),
                    ),
                    DropdownMenuItem(
                      value: WeightGoal.maintain,
                      child: Text('⚖️ Maintien'),
                    ),
                    DropdownMenuItem(
                      value: WeightGoal.gain,
                      child: Text('📈 Prise de masse (+300 kcal)'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _weightGoal = v);
                  },
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _useCustomGoal,
                  onChanged: (v) => setState(() => _useCustomGoal = v),
                  title: const Text(
                    'Définir un objectif calorique personnalisé',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
                if (_useCustomGoal) ...[
                  const SizedBox(height: 6),
                  TextField(
                    controller: _customGoalCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Objectif journalier personnalisé',
                      suffixText: 'kcal',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ],
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Objectif calorique journalier retenu',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${previewGoal.round()} kcal / jour',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      if (_useCustomGoal)
                        Text(
                          'Estimation Mifflin-St Jeor : ${calculatedGoal.round()} kcal',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                if (_statusMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _statusMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _isSaving
                      ? null
                      : () => _save(
                    builtProfile: currentProfile,
                    calculatedGoal: calculatedGoal,
                  ),
                  icon: const Icon(Icons.check_rounded),
                  label: Text(
                    _isSaving
                        ? 'Enregistrement...'
                        : 'Enregistrer le profil et l\'objectif',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
