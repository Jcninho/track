
import 'package:material_ui/material_ui.dart';
import '../../core/utils/date_utils.dart';
import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/food_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/entities/saved_composed_dish_entity.dart';
import '../../domain/usecases/watch_daily_summary.dart';
import '../theme/app_theme.dart';
import '../widgets/add_meal_sheet.dart';
import '../widgets/food_category_helper.dart';
import '../widgets/nutri_confirm_dialog.dart';

class TomorrowMealPlannerPage extends StatelessWidget {
  final WatchDailySummary watchDailySummary;
  final List<FoodEntity> foods;
  final List<SavedComposedDishEntity> savedComposedDishes;
  final Future<void> Function({
  required FoodEntity food,
  required double grams,
  required MealType mealType,
  required DateTime targetDate,
  }) onAddMealForDate;
  final Future<void> Function({
  required String dishName,
  required MealType mealType,
  required List<DishComponentEntity> components,
  required DateTime targetDate,
  bool saveAsReusableFood,
  bool saveComposedRecipe,
  }) onAddComposedMealForDate;
  final Future<void> Function({
  required String title,
  required MealType mealType,
  required double grams,
  required double totalKcal,
  required DateTime targetDate,
  double proteinGrams,
  double carbsGrams,
  double fatGrams,
  bool saveToCatalog,
  }) onAddManualMealForDate;
  final Future<void> Function(int? id) onDeleteMeal;

  const TomorrowMealPlannerPage({
    super.key,
    required this.watchDailySummary,
    required this.foods,
    required this.savedComposedDishes,
    required this.onAddMealForDate,
    required this.onAddComposedMealForDate,
    required this.onAddManualMealForDate,
    required this.onDeleteMeal,
  });

  DateTime get _tomorrow =>
      normalizeDay(DateTime.now().add(const Duration(days: 1)));

  void _openAddForTomorrow(BuildContext context) {
    final tomorrow = _tomorrow;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddMealSheet(
        foods: foods,
        savedComposedDishes: savedComposedDishes,
        onSubmit: (food, grams, mealType) => onAddMealForDate(
          food: food,
          grams: grams,
          mealType: mealType,
          targetDate: tomorrow,
        ),
        onSubmitComposedMeal: ({
          required String dishName,
          required MealType mealType,
          required List<DishComponentEntity> components,
          bool saveAsReusableFood = false,
          bool saveComposedRecipe = true,
        }) =>
            onAddComposedMealForDate(
              dishName: dishName,
              mealType: mealType,
              components: components,
              targetDate: tomorrow,
              saveAsReusableFood: saveAsReusableFood,
              saveComposedRecipe: saveComposedRecipe,
            ),
        onSubmitManual: ({
          required String title,
          required MealType mealType,
          required double grams,
          required double totalKcal,
          double proteinGrams = 0,
          double carbsGrams = 0,
          double fatGrams = 0,
          bool saveToCatalog = false,
        }) =>
            onAddManualMealForDate(
              title: title,
              mealType: mealType,
              grams: grams,
              totalKcal: totalKcal,
              targetDate: tomorrow,
              proteinGrams: proteinGrams,
              carbsGrams: carbsGrams,
              fatGrams: fatGrams,
              saveToCatalog: saveToCatalog,
            ),
      ),
    );
  }

  Future<void> _openAutoFillDialog(
      BuildContext context,
      double remainingKcal,
      ) async {
    final validFoods = foods.where((f) => f.kcalPer100g > 0).toList();
    if (validFoods.isEmpty || remainingKcal <= 0) return;

    FoodEntity selectedFood = validFoods.first;
    MealType selectedMeal = MealType.diner;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) {
          final computedGrams =
              (remainingKcal * 100.0) / selectedFood.kcalPer100g;

          return AlertDialog(
            title: const Text('🎯 Ajuster pour atteindre l\'objectif'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Il reste ${remainingKcal.round()} kcal à planifier pour atteindre la cible.',
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<MealType>(
                  initialValue: selectedMeal,
                  decoration: const InputDecoration(labelText: 'Moment'),
                  items: MealType.values
                      .map(
                        (m) => DropdownMenuItem(
                      value: m,
                      child: Text('${mealTypeEmoji(m)} ${mealTypeLabel(m)}'),
                    ),
                  )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setStateDialog(() => selectedMeal = v);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<FoodEntity>(
                  initialValue: selectedFood,
                  isExpanded: true,
                  decoration:
                  const InputDecoration(labelText: 'Aliment / plat'),
                  items: validFoods
                      .map(
                        (f) => DropdownMenuItem(
                      value: f,
                      child: Text(
                        '${f.name} (${f.kcalPer100g.round()} kcal/100g)',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setStateDialog(() => selectedFood = v);
                  },
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Portion recommandée : ${computedGrams.round()} g (= ${remainingKcal.round()} kcal)',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Annuler'),
              ),
              FilledButton(
                onPressed: () async {
                  await onAddMealForDate(
                    food: selectedFood,
                    grams: computedGrams.roundToDouble(),
                    mealType: selectedMeal,
                    targetDate: _tomorrow,
                  );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Planifier'),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tomorrow = _tomorrow;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planifier demain'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddForTomorrow(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ajouter un repas'),
      ),
      body: StreamBuilder<DailySummary>(
        stream: watchDailySummary(tomorrow),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erreur : ${snapshot.error}',
                style: const TextStyle(color: AppColors.danger),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final summary = snapshot.data!;
          final goal = summary.goalKcal <= 0 ? 2100.0 : summary.goalKcal;
          final ratio = (summary.consumedKcal / goal).clamp(0.0, 1.0);
          final remaining = summary.remainingKcal;
          final isOver = remaining < -20;
          final isOnTarget = remaining.abs() <= 50 && summary.consumedKcal > 0;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(
                            child: Text(
                              '🗓️ Objectif de demain',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isOver
                                  ? const Color(0xFFFEE2E2)
                                  : AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              isOnTarget
                                  ? '✅ Objectif atteint'
                                  : isOver
                                  ? '+${remaining.abs().round()} kcal au-dessus'
                                  : '${remaining.round()} kcal à planifier',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: isOver
                                    ? AppColors.danger
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${summary.consumedKcal.round()} / ${goal.round()} kcal',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Protéines ${summary.proteinGrams.round()}g • Glucides ${summary.carbsGrams.round()}g • Lipides ${summary.fatGrams.round()}g',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 10,
                          backgroundColor: AppColors.background,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isOver ? AppColors.danger : AppColors.primary,
                          ),
                        ),
                      ),
                      if (remaining > 30 && foods.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: () =>
                              _openAutoFillDialog(context, remaining),
                          icon: const Icon(Icons.auto_fix_high_rounded),
                          label: Text(
                            'Compléter les ${remaining.round()} kcal restantes',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ...MealType.values.map((mealType) {
                final group = summary.meals
                    .where((m) => m.mealType == mealType)
                    .toList();
                final groupKcal =
                group.fold<double>(0, (sum, item) => sum + item.totalKcal);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${mealTypeEmoji(mealType)} ${mealTypeLabel(mealType)}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                '${groupKcal.round()} kcal',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 16, color: AppColors.border),
                          if (group.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                'Aucun repas prévu sur ce créneau.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            )
                          else
                            ...group.map(
                                  (entry) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                title: Text(
                                  entry.food.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                subtitle: Text('${entry.grams.round()} g'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '${entry.totalKcal.round()} kcal',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        size: 20,
                                        color: AppColors.danger,
                                      ),
                                      onPressed: () async {
                                        final ok = await showNutriConfirmDialog(
                                          context: context,
                                          title: 'Retirer ce repas prévu ?',
                                          message:
                                          'Supprimer « ${entry.food.name} » de la planification de demain ?',
                                          confirmLabel: 'Retirer',
                                        );
                                        if (ok) await onDeleteMeal(entry.id);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
