import 'package:material_ui/material_ui.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../theme/app_theme.dart';
import 'food_category_helper.dart';
import 'nutri_confirm_dialog.dart';

class MealJournalSection extends StatelessWidget {
  final List<MealEntryEntity> meals;
  final Future<void> Function(int? id) onDeleteMeal;
  final VoidCallback onAddMealPressed;

  const MealJournalSection({
    super.key,
    required this.meals,
    required this.onDeleteMeal,
    required this.onAddMealPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Text('🥗', style: TextStyle(fontSize: 18)),
                SizedBox(width: 8),
                Text(
                  'Journal des repas',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            TextButton.icon(
              onPressed: onAddMealPressed,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Ajouter'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (meals.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text('🍽️', style: TextStyle(fontSize: 32)),
                  const SizedBox(height: 8),
                  const Text(
                    'Aucun repas enregistré ce jour',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Ajoutez un aliment, un plat composé ou une collation manuelle.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: onAddMealPressed,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Ajouter un repas'),
                  ),
                ],
              ),
            ),
          )
        else
          ...MealType.values.map((type) {
            final group = meals.where((m) => m.mealType == type).toList();
            if (group.isEmpty) return const SizedBox.shrink();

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
                            '${mealTypeEmoji(type)} ${mealTypeLabel(type)}',
                            style: const TextStyle(
                              fontSize: 14,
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
                      ...group.map((entry) {
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: Text(
                            entry.food.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '${entry.grams.round()} g • P ${entry.totalProtein.round()}g • G ${entry.totalCarbs.round()}g • L ${entry.totalFat.round()}g',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${entry.totalKcal.round()} kcal',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Supprimer',
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 20,
                                  color: AppColors.danger,
                                ),
                                onPressed: () async {
                                  final confirmed = await showNutriConfirmDialog(
                                    context: context,
                                    title: 'Supprimer l\'entrée ?',
                                    message:
                                    'Retirer « ${entry.food.name} » (${entry.totalKcal.round()} kcal) du journal ?',
                                    confirmLabel: 'Supprimer',
                                  );
                                  if (confirmed) {
                                    await onDeleteMeal(entry.id);
                                  }
                                },
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}
