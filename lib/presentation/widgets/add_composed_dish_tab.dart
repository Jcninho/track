import 'package:material_ui/material_ui.dart';
import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/food_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../theme/app_theme.dart';
import 'food_category_helper.dart';

class AddComposedDishTab extends StatefulWidget {
  final List<FoodEntity> foods;
  final Future<void> Function({
  required String dishName,
  required MealType mealType,
  required List<DishComponentEntity> components,
  bool saveAsReusableFood,
  bool saveComposedRecipe,
  }) onSubmitComposedMeal;

  const AddComposedDishTab({
    super.key,
    required this.foods,
    required this.onSubmitComposedMeal,
  });

  @override
  State<AddComposedDishTab> createState() => _AddComposedDishTabState();
}

class _AddComposedDishTabState extends State<AddComposedDishTab> {
  MealType _selectedMeal = MealType.dejeuner;
  final _dishNameCtrl = TextEditingController();
  final _gramsCtrl = TextEditingController(text: '150');
  FoodEntity? _selectedIngredient;
  final List<DishComponentEntity> _components = [];

  bool _saveComposedRecipe = true;
  bool _saveAsReusableFood = false;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    if (widget.foods.isNotEmpty) {
      _selectedIngredient = widget.foods.first;
    }
  }

  @override
  void dispose() {
    _dishNameCtrl.dispose();
    _gramsCtrl.dispose();
    super.dispose();
  }

  void _addIngredient() {
    final ingredient = _selectedIngredient;
    if (ingredient == null) {
      setState(() => _errorMessage = 'Sélectionnez un ingrédient.');
      return;
    }

    final grams =
        double.tryParse(_gramsCtrl.text.replaceAll(',', '.').trim()) ?? 0;
    if (grams <= 0) {
      setState(() => _errorMessage = 'Le grammage doit être supérieur à 0 g.');
      return;
    }

    setState(() {
      _errorMessage = null;
      _components.add(
        DishComponentEntity(ingredient: ingredient, grams: grams),
      );
    });
  }

  Future<void> _submit() async {
    final name = _dishNameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _errorMessage = 'Donnez un nom au plat composé.');
      return;
    }
    if (_components.isEmpty) {
      setState(() => _errorMessage = 'Ajoutez au moins un ingrédient.');
      return;
    }

    setState(() {
      _errorMessage = null;
      _isSaving = true;
    });

    try {
      await widget.onSubmitComposedMeal(
        dishName: name,
        mealType: _selectedMeal,
        components: List.unmodifiable(_components),
        saveAsReusableFood: _saveAsReusableFood,
        saveComposedRecipe: _saveComposedRecipe,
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
    final totalGrams = _components.fold<double>(0, (s, c) => s + c.grams);
    final totalKcal = _components.fold<double>(0, (s, c) => s + c.kcal);
    final totalProtein =
    _components.fold<double>(0, (s, c) => s + c.proteinGrams);
    final totalCarbs = _components.fold<double>(0, (s, c) => s + c.carbsGrams);
    final totalFat = _components.fold<double>(0, (s, c) => s + c.fatGrams);

    final activeIngredient = _selectedIngredient ??
        (widget.foods.isNotEmpty ? widget.foods.first : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<MealType>(
          initialValue: _selectedMeal,
          decoration: const InputDecoration(labelText: 'Moment du repas'),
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
        TextField(
          controller: _dishNameCtrl,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Nom du plat composé',
            hintText: 'Ex. Garba, Attiéké + Alloco + Poisson...',
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '🧺 Ajouter un ingrédient et son grammage',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<FoodEntity>(
                initialValue: activeIngredient,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Ingrédient'),
                items: widget.foods
                    .map(
                      (f) => DropdownMenuItem(
                    value: f,
                    child: Text(
                      '${categoryEmoji(f.category)} ${f.name} (${f.kcalPer100g.round()} kcal/100g)',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedIngredient = v);
                },
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _gramsCtrl,
                      keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Quantité',
                        suffixText: 'g',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FilledButton.tonalIcon(
                    onPressed: widget.foods.isEmpty ? null : _addIngredient,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Ajouter'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (_components.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Ajoutez les ingrédients qui composent ce plat.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          )
        else
          ..._components.asMap().entries.map((entry) {
            final index = entry.key;
            final comp = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                dense: true,
                title: Text(
                  comp.ingredient.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${comp.grams.round()} g'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${comp.kcal.round()} kcal',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () =>
                          setState(() => _components.removeAt(index)),
                    ),
                  ],
                ),
              ),
            );
          }),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                '${totalKcal.round()} kcal • ${totalGrams.round()} g',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'P ${totalProtein.round()}g • G ${totalCarbs.round()}g • L ${totalFat.round()}g',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          value: _saveComposedRecipe,
          onChanged: (v) => setState(() => _saveComposedRecipe = v ?? true),
          title: const Text(
            'Sauvegarder la recette pour la réutiliser',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          value: _saveAsReusableFood,
          onChanged: (v) => setState(() => _saveAsReusableFood = v ?? false),
          title: const Text(
            'Ajouter aussi dans la liste des aliments',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        if (_errorMessage != null) ...[
          Text(
            _errorMessage!,
            style: const TextStyle(color: AppColors.danger, fontSize: 12),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 6),
        FilledButton.icon(
          onPressed: _isSaving ? null : _submit,
          icon: const Icon(Icons.check_circle_outline_rounded),
          label: Text(
            _isSaving ? 'Enregistrement...' : 'Enregistrer le plat composé',
          ),
        ),
      ],
    );
  }
}
