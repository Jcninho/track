import 'package:material_ui/material_ui.dart';
import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/food_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/entities/saved_composed_dish_entity.dart';
import '../theme/app_theme.dart';
import 'add_composed_dish_tab.dart';
import 'add_manual_meal_tab.dart';
import 'food_category_helper.dart';
import 'nutri_sheet_shell.dart';
import 'saved_composed_dish_picker.dart';

enum _AddMealMode { singleFood, composedDish, manual }

class AddMealSheet extends StatefulWidget {
  final List<FoodEntity> foods;
  final List<SavedComposedDishEntity> savedComposedDishes;
  final Future<void> Function(
      FoodEntity food,
      double grams,
      MealType mealType,
      ) onSubmit;
  final Future<void> Function({
  required String dishName,
  required MealType mealType,
  required List<DishComponentEntity> components,
  bool saveAsReusableFood,
  bool saveComposedRecipe,
  }) onSubmitComposedMeal;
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

  const AddMealSheet({
    super.key,
    required this.foods,
    required this.savedComposedDishes,
    required this.onSubmit,
    required this.onSubmitComposedMeal,
    required this.onSubmitManual,
  });

  @override
  State<AddMealSheet> createState() => _AddMealSheetState();
}

class _AddMealSheetState extends State<AddMealSheet> {
  static const List<int> _presetGrams = [100, 150, 200, 250];

  _AddMealMode _mode = _AddMealMode.singleFood;
  bool _useSavedDish = false;
  String? _selectedCategory;
  final TextEditingController _searchCtrl = TextEditingController();
  FoodEntity? _selectedFood;
  MealType _selectedMeal = MealType.dejeuner;
  final TextEditingController _gramsCtrl = TextEditingController(text: '150');
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.foods.isNotEmpty) {
      _selectedFood = widget.foods.first;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _gramsCtrl.dispose();
    super.dispose();
  }

  void _setPreset(int g) {
    _gramsCtrl.text = g.toString();
    setState(() {});
  }

  List<FoodEntity> _filteredFoods() {
    final query = _searchCtrl.text.trim().toLowerCase();
    final grouped = groupFoodsByType(widget.foods);
    final ordered = <FoodEntity>[];

    for (final entry in grouped.entries) {
      if (_selectedCategory != null && entry.key != _selectedCategory) {
        continue;
      }
      for (final item in entry.value) {
        if (query.isEmpty ||
            item.name.toLowerCase().contains(query) ||
            item.category.toLowerCase().contains(query)) {
          ordered.add(item);
        }
      }
    }

    return ordered;
  }

  @override
  Widget build(BuildContext context) {
    final groupedFoods = groupFoodsByType(widget.foods);
    final filtered = _filteredFoods();
    final activeFood = _selectedFood != null &&
        filtered.any((f) => f.id == _selectedFood?.id && f.name == _selectedFood?.name)
        ? _selectedFood
        : (filtered.isNotEmpty ? filtered.first : null);

    final grams =
        double.tryParse(_gramsCtrl.text.replaceAll(',', '.').trim()) ?? 0;
    final ratio = grams / 100.0;
    final previewKcal = ((activeFood?.kcalPer100g ?? 0) * ratio).round();
    final previewProtein = ((activeFood?.proteinPer100g ?? 0) * ratio).round();
    final previewCarbs = ((activeFood?.carbsPer100g ?? 0) * ratio).round();
    final previewFat = ((activeFood?.fatPer100g ?? 0) * ratio).round();

    final subtitle = switch (_mode) {
      _AddMealMode.singleFood =>
      'Aliments rangés par type de plat et ajustement du grammage',
      _AddMealMode.composedDish =>
      'Composez un plat avec ses ingrédients ou réutilisez un plat enregistré',
      _AddMealMode.manual =>
      'Saisissez librement un repas ou une collation',
    };

    return NutriSheetShell(
      emoji: switch (_mode) {
        _AddMealMode.singleFood => '🍽️',
        _AddMealMode.composedDish => '🍲',
        _AddMealMode.manual => '✍️',
      },
      title: 'Ajouter au journal',
      subtitle: subtitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<_AddMealMode>(
            segments: const [
              ButtonSegment(
                value: _AddMealMode.singleFood,
                label: Text('🍽️ Aliment'),
              ),
              ButtonSegment(
                value: _AddMealMode.composedDish,
                label: Text('🍲 Plat'),
              ),
              ButtonSegment(
                value: _AddMealMode.manual,
                label: Text('✍️ Manuel'),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: (val) => setState(() => _mode = val.first),
          ),
          const SizedBox(height: 16),
          if (_mode == _AddMealMode.composedDish) ...[
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  label: Text('✨ Nouveau plat'),
                ),
                ButtonSegment(
                  value: true,
                  label: Text('📌 Plats enregistrés'),
                ),
              ],
              selected: {_useSavedDish},
              onSelectionChanged: (val) =>
                  setState(() => _useSavedDish = val.first),
            ),
            const SizedBox(height: 14),
            if (_useSavedDish)
              SavedComposedDishPicker(
                savedDishes: widget.savedComposedDishes,
                onSubmitComposedMeal: widget.onSubmitComposedMeal,
              )
            else
              AddComposedDishTab(
                foods: widget.foods,
                onSubmitComposedMeal: widget.onSubmitComposedMeal,
              ),
          ] else if (_mode == _AddMealMode.manual)
            AddManualMealTab(onSubmitManual: widget.onSubmitManual)
          else ...[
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
              const Text(
                'Ranger / filtrer par type de plat',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('✨ Tous'),
                      selected: _selectedCategory == null,
                      selectedColor: AppColors.primaryLight,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: 8),
                    ...groupedFoods.keys.map((cat) {
                      final selected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text('${categoryEmoji(cat)} $cat'),
                          selected: selected,
                          selectedColor: AppColors.primaryLight,
                          onSelected: (_) => setState(
                                () => _selectedCategory = selected ? null : cat,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  labelText: 'Rechercher un aliment ou plat',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'Aucun élément ne correspond au filtre.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                )
              else ...[
                DropdownButtonFormField<FoodEntity>(
                  initialValue: activeFood,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Aliment / plat'),
                  items: filtered
                      .map(
                        (f) => DropdownMenuItem(
                      value: f,
                      child: Text(
                        '${categoryEmoji(f.category)} [${f.category}] ${f.name} • ${f.kcalPer100g.round()} kcal/100g',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedFood = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _gramsCtrl,
                  keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Quantité',
                    suffixText: 'g',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: _presetGrams.map((g) {
                    final isSelected = grams.round() == g;
                    return ChoiceChip(
                      label: Text('${g}g'),
                      selected: isSelected,
                      selectedColor: AppColors.primaryLight,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                      onSelected: (_) => _setPreset(g),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$previewKcal kcal',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Protéines ${previewProtein}g • Glucides ${previewCarbs}g • Lipides ${previewFat}g',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: (activeFood != null && grams > 0 && !_isSaving)
                      ? () async {
                    setState(() => _isSaving = true);
                    try {
                      await widget.onSubmit(
                        activeFood,
                        grams,
                        _selectedMeal,
                      );
                      if (context.mounted) Navigator.pop(context);
                    } finally {
                      if (mounted) setState(() => _isSaving = false);
                    }
                  }
                      : null,
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: Text(
                    _isSaving ? 'Ajout en cours...' : 'Ajouter au journal',
                  ),
                ),
              ],
            ],
        ],
      ),
    );
  }
}
