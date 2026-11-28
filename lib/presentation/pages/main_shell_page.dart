import 'package:material_ui/material_ui.dart';
import 'package:track/presentation/pages/tomorrow_meal_planner_page.dart';

import '../../core/di/injection_container.dart';
import '../theme/app_theme.dart';
import '../widgets/add_custom_food_sheet.dart';
import '../widgets/add_meal_sheet.dart';
import '../widgets/date_selector_bar.dart';
import '../widgets/hydration_card.dart';
import '../widgets/meal_journal_section.dart';
import '../widgets/summary_card.dart';
import 'goal_calculator_page.dart';
import 'weekly_stats_page.dart';

class MainShellPage extends StatefulWidget {
  final AppDependencies deps;

  const MainShellPage({super.key, required this.deps});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;

  void _openAddMealSheet() {
    final ctrl = widget.deps.trackerController;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddMealSheet(
        foods: ctrl.foods,
        savedComposedDishes: ctrl.savedComposedDishes,
        onSubmit: (food, grams, mealType) =>
            ctrl.addMeal(food: food, grams: grams, mealType: mealType),
        onSubmitComposedMeal: ctrl.addComposedMeal,
        onSubmitManual: ctrl.addManualMeal,
      ),
    );
  }

  void _openAddCustomFoodSheet() {
    final ctrl = widget.deps.trackerController;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddCustomFoodSheet(onSubmit: ctrl.addCustomFood),
    );
  }

  void _openTomorrowPlanner() {
    final ctrl = widget.deps.trackerController;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AnimatedBuilder(
          animation: ctrl,
          builder: (context, _) => TomorrowMealPlannerPage(
            watchDailySummary: widget.deps.watchDailySummary,
            foods: ctrl.foods,
            savedComposedDishes: ctrl.savedComposedDishes,
            onAddMealForDate: ({
              required food,
              required grams,
              required mealType,
              required targetDate,
            }) =>
                ctrl.addMeal(
                  food: food,
                  grams: grams,
                  mealType: mealType,
                  date: targetDate,
                ),
            onAddComposedMealForDate: ({
              required dishName,
              required mealType,
              required components,
              required targetDate,
              saveAsReusableFood = false,
              saveComposedRecipe = true,
            }) =>
                ctrl.addComposedMeal(
                  dishName: dishName,
                  mealType: mealType,
                  components: components,
                  saveAsReusableFood: saveAsReusableFood,
                  saveComposedRecipe: saveComposedRecipe,
                  date: targetDate,
                ),
            onAddManualMealForDate: ({
              required title,
              required mealType,
              required grams,
              required totalKcal,
              required targetDate,
              proteinGrams = 0,
              carbsGrams = 0,
              fatGrams = 0,
              saveToCatalog = false,
            }) =>
                ctrl.addManualMeal(
                  title: title,
                  mealType: mealType,
                  grams: grams,
                  totalKcal: totalKcal,
                  proteinGrams: proteinGrams,
                  carbsGrams: carbsGrams,
                  fatGrams: fatGrams,
                  saveToCatalog: saveToCatalog,
                  date: targetDate,
                ),
            onDeleteMeal: ctrl.deleteMeal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = widget.deps.trackerController;

    return AnimatedBuilder(
      animation: ctrl,
      builder: (context, _) {
        final summary = ctrl.summary;

        final titles = [
          'NutriSuivi',
          'Statistiques 7 jours',
          'Profil, IMC & Objectif',
        ];

        final pages = [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              DateSelectorBar(
                selectedDate: ctrl.selectedDate,
                onDateChanged: ctrl.changeDate,
              ),
              const SizedBox(height: 12),
              SummaryCard(
                summary: summary,
                onEditGoal: () => setState(() => _currentIndex = 2),
              ),
              const SizedBox(height: 12),
              HydrationCard(
                glasses: summary.waterGlasses,
                targetGlasses: summary.waterTargetGlasses,
                glassVolumeMl: summary.glassVolumeMl,
                onIncrement: ctrl.incrementWater,
                onDecrement: ctrl.decrementWater,
              ),
              const SizedBox(height: 16),
              MealJournalSection(
                meals: summary.meals,
                onDeleteMeal: ctrl.deleteMeal,
                onAddMealPressed: _openAddMealSheet,
              ),
            ],
          ),
          WeeklyStatsPage(
            watchWeeklyHistory: widget.deps.watchWeeklyHistory,
            anchorDate: ctrl.selectedDate,
            dailyGoalKcal: summary.goalKcal,
          ),
          GoalCalculatorPage(
            initialProfile: ctrl.userProfile,
            currentGoalKcal: summary.goalKcal,
            calculateBmi: widget.deps.calculateBmi,
            calculateDailyGoal: widget.deps.calculateDailyGoal,
            onSaveProfileAndGoal: ctrl.saveUserProfileAndGoal,
          ),
        ];

        return Scaffold(
          appBar: AppBar(
            title: Text(titles[_currentIndex]),
            actions: [
              IconButton(
                tooltip: 'Nouvel aliment ou plat',
                onPressed: _openAddCustomFoodSheet,
                icon: const Icon(Icons.restaurant_menu_rounded),
              ),
              if (_currentIndex == 0)
                IconButton(
                  tooltip: 'Planifier un repas',
                  onPressed: _openTomorrowPlanner,
                  icon: const Icon(Icons.add_rounded),
                ),
            ],
          ),
          body: Column(
            children: [
              if (ctrl.errorMessage != null)
                Container(
                  width: double.infinity,
                  color: const Color(0xFFFEE2E2),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    ctrl.errorMessage!,
                    style: const TextStyle(
                      color: AppColors.danger,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              Expanded(child: pages[_currentIndex]),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _openAddMealSheet,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Ajouter'),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today_rounded),
                label: 'Aujourd\'hui',
              ),
              NavigationDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart_rounded),
                label: '7 jours',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profil & IMC',
              ),
            ],
          ),
        );
      },
    );
  }
}
