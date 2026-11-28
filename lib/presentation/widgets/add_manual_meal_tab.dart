import 'package:material_ui/material_ui.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../theme/app_theme.dart';
import 'food_category_helper.dart';

class AddManualMealTab extends StatefulWidget {
  final Future<void> Function({
  required String title,
  required MealType mealType,
  required double grams,
  required double totalKcal,
  double proteinGrams,
  double carbsGrams,
  double fatGrams,
  bool saveToCatalog,
  }) onSubmitManual;

  const AddManualMealTab({
    super.key,
    required this.onSubmitManual,
  });

  @override
  State<AddManualMealTab> createState() => _AddManualMealTabState();
}

class _AddManualMealTabState extends State<AddManualMealTab> {
  final _formKey = GlobalKey<FormState>();
  MealType _selectedMeal = MealType.collation;
  final _titleCtrl = TextEditingController();
  final _kcalCtrl = TextEditingController();
  final _gramsCtrl = TextEditingController(text: '100');
  final _proteinCtrl = TextEditingController(text: '0');
  final _carbsCtrl = TextEditingController(text: '0');
  final _fatCtrl = TextEditingController(text: '0');
  bool _saveToCatalog = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _kcalCtrl.dispose();
    _gramsCtrl.dispose();
    _proteinCtrl.dispose();
    _carbsCtrl.dispose();
    _fatCtrl.dispose();
    super.dispose();
  }

  double _parseNum(String raw, {double fallback = 0}) {
    return double.tryParse(raw.replaceAll(',', '.').trim()) ?? fallback;
  }

  String? _reqPositive(String? val, String label) {
    final n = _parseNum(val ?? '', fallback: -1);
    if (n <= 0) return '$label > 0 requis';
    return null;
  }

  String? _reqNonNegative(String? val, String label) {
    final n = _parseNum(val ?? '', fallback: -1);
    if (n < 0) return '$label invalide';
    return null;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    try {
      await widget.onSubmitManual(
        title: _titleCtrl.text,
        mealType: _selectedMeal,
        grams: _parseNum(_gramsCtrl.text, fallback: 100),
        totalKcal: _parseNum(_kcalCtrl.text),
        proteinGrams: _parseNum(_proteinCtrl.text),
        carbsGrams: _parseNum(_carbsCtrl.text),
        fatGrams: _parseNum(_fatCtrl.text),
        saveToCatalog: _saveToCatalog,
      );
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<MealType>(
            initialValue: _selectedMeal,
            decoration: const InputDecoration(labelText: 'Type de repas / collation'),
            items: MealType.values
                .map(
                  (m) => DropdownMenuItem(
                value: m,
                child: Text('${mealTypeEmoji(m)} ${mealTypeLabel(m)}'),
              ),
            )
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _selectedMeal = v);
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _titleCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Nom du repas ou de la collation',
              hintText: 'Ex. Collation yaourt + amandes',
            ),
            validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Nom obligatoire' : null,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _kcalCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Calories totales',
                    suffixText: 'kcal',
                  ),
                  validator: (v) => _reqPositive(v, 'Calories'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _gramsCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Portion',
                    suffixText: 'g',
                  ),
                  validator: (v) => _reqPositive(v, 'Portion'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Macros (optionnel)',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _proteinCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Protéines (g)'),
                  validator: (v) => _reqNonNegative(v, 'Protéines'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: _carbsCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Glucides (g)'),
                  validator: (v) => _reqNonNegative(v, 'Glucides'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: _fatCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Lipides (g)'),
                  validator: (v) => _reqNonNegative(v, 'Lipides'),
                ),
              ),
            ],
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _saveToCatalog,
            onChanged: (v) => setState(() => _saveToCatalog = v ?? false),
            title: const Text(
              'Enregistrer aussi dans mes aliments',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _isSaving ? null : _save,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label:
            Text(_isSaving ? 'Enregistrement...' : 'Ajouter au journal'),
          ),
        ],
      ),
    );
  }
}
