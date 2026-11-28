import '../../data/datasources/local/app_database.dart';
import '../../data/repositories/composed_dish_repository_impl.dart';
import '../../data/repositories/food_repository_impl.dart';
import '../../data/repositories/meal_repository_impl.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/user_profile_repository_impl.dart';
import '../../domain/repositories/composed_dish_repository.dart';
import '../../domain/repositories/food_repository.dart';
import '../../domain/repositories/meal_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../../domain/usecases/add_composed_meal.dart';
import '../../domain/usecases/add_custom_food.dart';
import '../../domain/usecases/add_manual_meal.dart';
import '../../domain/usecases/add_meal_entry.dart';
import '../../domain/usecases/calculate_bmi.dart';
import '../../domain/usecases/calculate_daily_goal.dart';
import '../../domain/usecases/watch_daily_summary.dart';
import '../../domain/usecases/watch_weekly_history.dart';
import '../../presentation/controllers/daily_tracker_controller.dart';

class AppDependencies {
  final AppDatabase database;
  final FoodRepository foodRepository;
  final ComposedDishRepository composedDishRepository;
  final MealRepository mealRepository;
  final SettingsRepository settingsRepository;
  final UserProfileRepository userProfileRepository;

  final CalculateDailyGoal calculateDailyGoal;
  final CalculateBmi calculateBmi;
  final AddMealEntry addMealEntry;
  final AddCustomFood addCustomFood;
  final AddManualMeal addManualMeal;
  final AddComposedMeal addComposedMeal;
  final WatchDailySummary watchDailySummary;
  final WatchWeeklyHistory watchWeeklyHistory;

  final DailyTrackerController trackerController;

  AppDependencies._({
    required this.database,
    required this.foodRepository,
    required this.composedDishRepository,
    required this.mealRepository,
    required this.settingsRepository,
    required this.userProfileRepository,
    required this.calculateDailyGoal,
    required this.calculateBmi,
    required this.addMealEntry,
    required this.addCustomFood,
    required this.addManualMeal,
    required this.addComposedMeal,
    required this.watchDailySummary,
    required this.watchWeeklyHistory,
    required this.trackerController,
  });

  factory AppDependencies.create() {
    final db = AppDatabase();

    final foodRepo = FoodRepositoryImpl(db.foodDao);
    final composedRepo = ComposedDishRepositoryImpl(dao: db.composedDishDao,
      db: db,);
    final mealRepo = MealRepositoryImpl(dao: db.mealDao,
      db: db,);
    final settingsRepo = SettingsRepositoryImpl(db.settingsAndWaterDao);
    final profileRepo = UserProfileRepositoryImpl(db.userProfileDao);

    final calcGoal = CalculateDailyGoal();
    final calcBmi = CalculateBmi();
    final addMeal = AddMealEntry(mealRepo);
    final addFood = AddCustomFood(foodRepo);
    final addManual = AddManualMeal(
      mealRepository: mealRepo,
      foodRepository: foodRepo,
    );
    final addComposed = AddComposedMeal(
      mealRepository: mealRepo,
      foodRepository: foodRepo,
      composedDishRepository: composedRepo,
    );
    final watchSummary = WatchDailySummary(
      mealRepository: mealRepo,
      settingsRepository: settingsRepo,
    );
    final watchHistory = WatchWeeklyHistory(mealRepo);

    final controller = DailyTrackerController(
      foodRepository: foodRepo,
      composedDishRepository: composedRepo,
      mealRepository: mealRepo,
      settingsRepository: settingsRepo,
      userProfileRepository: profileRepo,
      addMealEntryUseCase: addMeal,
      addCustomFoodUseCase: addFood,
      addManualMealUseCase: addManual,
      addComposedMealUseCase: addComposed,
      watchDailySummaryUseCase: watchSummary,
    );

    return AppDependencies._(
      database: db,
      foodRepository: foodRepo,
      composedDishRepository: composedRepo,
      mealRepository: mealRepo,
      settingsRepository: settingsRepo,
      userProfileRepository: profileRepo,
      calculateDailyGoal: calcGoal,
      calculateBmi: calcBmi,
      addMealEntry: addMeal,
      addCustomFood: addFood,
      addManualMeal: addManual,
      addComposedMeal: addComposed,
      watchDailySummary: watchSummary,
      watchWeeklyHistory: watchHistory,
      trackerController: controller,
    );
  }

  Future<void> dispose() async {
    trackerController.dispose();
    await database.close();
  }
}
