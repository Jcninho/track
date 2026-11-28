import 'package:material_ui/material_ui.dart';
import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/entities/saved_composed_dish_entity.dart';
import '../theme/app_theme.dart';
import 'food_category_helper.dart';

class SavedComposedDishPicker extends StatefulWidget {
  final List<SavedComposedDishEntity> savedDishes;
  final Future<void> Function({
  required String dishName,
  required MealType mealType,
  required List<DishComponentEntity> components,
  bool saveAsReusableFood,
  bool saveComposedRecipe,
  }) onSubmitComposedMeal;

  const SavedComposedDishPicker({
    super.key,
    required this.savedDishes,
    required this.onSubmitComposedMeal,
  });

  @override
  State<SavedComposedDishPicker> createState() => _SavedComposedDishPickerState();
}

class _SavedComposedDishPickerState extends State<SavedComposedDishPicker> {
  SavedComposedDishEntity? _selectedDish;
  MealType _mealType = MealType.dejeuner;
  List<DishComponentEntity> _editableComponents = [];
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.savedDishes.isNotEmpty) {
      _selectDish(widget.savedDishes.first);
    }
  }

  @override
  void didUpdateWidget(covariant SavedComposedDishPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.savedDishes.isNotEmpty &&
        (_selectedDish == null ||
            !widget.savedDishes.any((d) => d.id == _selectedDish?.id))) {
      _selectDish(widget.savedDishes.first);
    }
  }

  void _selectDish(SavedComposedDishEntity dish) {
    setState(() {
      _selectedDish = dish;
      _editableComponents = dish.components
          .map(
            (c) => DishComponentEntity(
          ingredient: c.ingredient,
          grams: c.grams,
        ),
      )
          .toList();
    });
  }

  Future<void> _editComponentGrams(int index) async {
    final current = _editableComponents[index];
    final ctrl = TextEditingController(text: current.grams.round().toString());

    final newGrams = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('⚖️ ${current.ingredient.name}'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Nouveau grammage',
            suffixText: 'g',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              final parsed =
              double.tryParse(ctrl.text.replaceAll(',', '.').trim());
              if (parsed != null && parsed > 0) {
                Navigator.pop(ctx, parsed);
              }
            },
            child: const Text('Valider'),
          ),
        ],
      ),
    );

    ctrl.dispose();

    if (newGrams != null && newGrams > 0) {
      setState(() {
        _editableComponents[index] = DishComponentEntity(
          ingredient: current.ingredient,
          grams: newGrams,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.savedDishes.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Text(
          'Aucun plat enregistré pour l\'instant. Créez-en un ci-dessus.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
      );
    }

    final dish = _selectedDish ?? widget.savedDishes.first;
    final totalKcal =
    _editableComponents.fold<double>(0, (s, c) => s + c.kcal);
    final totalGrams =
    _editableComponents.fold<double>(0, (s, c) => s + c.grams);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<MealType>(
          initialValue: _mealType,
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
            if (v != null) setState(() => _mealType = v);
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<SavedComposedDishEntity>(
          initialValue: dish,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Plat enregistré'),
          items: widget.savedDishes
              .map(
                (d) => DropdownMenuItem(
              value: d,
              child: Text(
                '🍲 ${d.name} (${d.totalKcal.round()} kcal)',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
              .toList(),
          onChanged: (v) {
            if (v != null) _selectDish(v);
          },
        ),
        const SizedBox(height: 10),
        const Text(
          'Ingrédients (touchez pour ajuster le grammage)',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        ..._editableComponents.asMap().entries.map((entry) {
          final idx = entry.key;
          final comp = entry.value;
          return Card(
            margin: const EdgeInsets.only(bottom: 6),
            child: ListTile(
              dense: true,
              onTap: () => _editComponentGrams(idx),
              title: Text(
                comp.ingredient.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text('${comp.grams.round()} g • Ajuster'),
              trailing: Text(
                '${comp.kcal.round()} kcal',
                style: const TextStyle(fontWeight: FontWeight.w800),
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
          child: Text(
            'Total : ${totalKcal.round()} kcal • ${totalGrams.round()} g',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: (_editableComponents.isEmpty || _isSaving)
              ? null
              : () async {
            setState(() => _isSaving = true);
            try {
              await widget.onSubmitComposedMeal(
                dishName: dish.name,
                mealType: _mealType,
                components: List.unmodifiable(_editableComponents),
                saveAsReusableFood: false,
                saveComposedRecipe: false,
              );
              if (context.mounted) Navigator.pop(context);
            } finally {
              if (mounted) setState(() => _isSaving = false);
            }
          },
          icon: const Icon(Icons.add_circle_outline_rounded),
          label: Text(_isSaving ? 'Ajout en cours...' : 'Ajouter au journal'),
        ),
      ],
    );
  }
}
