import 'package:material_ui/material_ui.dart';
import '../../domain/entities/food_entity.dart';
import '../theme/app_theme.dart';
import 'food_category_helper.dart';
import 'nutri_sheet_shell.dart';

class AddCustomFoodSheet extends StatefulWidget {
  final Future<void> Function(FoodEntity food) onSubmit;

  const AddCustomFoodSheet({
    super.key,
    required this.onSubmit,
  });

  @override
  State<AddCustomFoodSheet> createState() => _AddCustomFoodSheetState();
}

class _AddCustomFoodSheetState extends State<AddCustomFoodSheet> {
  static const List<String> _presetCategories = [
    'Féculents',
    'Viandes & Poissons',
    'Légumes',
    'Fruits & Matières grasses',
    'Plats composés',
    'Collations',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController(text: 'Féculents');
  final _kcalCtrl = TextEditingController();
  final _proteinCtrl = TextEditingController(text: '0');
  final _carbsCtrl = TextEditingController(text: '0');
  final _fatCtrl = TextEditingController(text: '0');

  bool _isSaving = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _categoryCtrl.dispose();
    _kcalCtrl.dispose();
    _proteinCtrl.dispose();
    _carbsCtrl.dispose();
    _fatCtrl.dispose();
    super.dispose();
  }

  double _parseNum(String raw, {double fallback = 0}) {
    return double.tryParse(raw.replaceAll(',', '.').trim()) ?? fallback;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _errorMessage = null;
      _isSaving = true;
    });

    try {
      await widget.onSubmit(
        FoodEntity(
          name: _nameCtrl.text.trim(),
          category: _categoryCtrl.text.trim().isEmpty
              ? 'Autres plats'
              : _categoryCtrl.text.trim(),
          kcalPer100g: _parseNum(_kcalCtrl.text),
          proteinPer100g: _parseNum(_proteinCtrl.text),
          carbsPer100g: _parseNum(_carbsCtrl.text),
          fatPer100g: _parseNum(_fatCtrl.text),
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return NutriSheetShell(
      emoji: '🥗',
      title: 'Nouvel aliment ou plat',
      subtitle: 'Valeurs nutritionnelles pour 100 g',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _nameCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nom de l\'aliment ou du plat',
                hintText: 'Ex. Sauce graine, Tilapia grillé...',
              ),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Nom obligatoire' : null,
            ),
            const SizedBox(height: 12),
            const Text(
              'Type de plat / catégorie',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: _presetCategories.map((cat) {
                final selected = _categoryCtrl.text.trim().toLowerCase() ==
                    cat.toLowerCase();
                return ChoiceChip(
                  label: Text('${categoryEmoji(cat)} $cat'),
                  selected: selected,
                  selectedColor: AppColors.primaryLight,
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color:
                    selected ? AppColors.primary : AppColors.textSecondary,
                  ),
                  onSelected: (_) => setState(() => _categoryCtrl.text = cat),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _categoryCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Catégorie personnalisée (optionnel)',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _kcalCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Calories pour 100 g',
                suffixText: 'kcal',
              ),
              validator: (v) {
                final n = _parseNum(v ?? '', fallback: -1);
                if (n < 0) return 'Calories invalides';
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _proteinCtrl,
                    keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Protéines (g)'),
                    validator: (v) {
                      final n = _parseNum(v ?? '', fallback: -1);
                      if (n < 0) return 'Invalide';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _carbsCtrl,
                    keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Glucides (g)'),
                    validator: (v) {
                      final n = _parseNum(v ?? '', fallback: -1);
                      if (n < 0) return 'Invalide';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: _fatCtrl,
                    keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Lipides (g)'),
                    validator: (v) {
                      final n = _parseNum(v ?? '', fallback: -1);
                      if (n < 0) return 'Invalide';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 10),
              Text(
                _errorMessage!,
                style: const TextStyle(color: AppColors.danger, fontSize: 12),
              ),
            ],
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _isSaving ? null : _save,
              icon: const Icon(Icons.save_rounded),
              label: Text(_isSaving ? 'Enregistrement...' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
