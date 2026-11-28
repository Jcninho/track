import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../core/utils/date_utils.dart';
import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/food_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/entities/saved_composed_dish_entity.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/composed_dish_repository.dart';
import '../../domain/repositories/food_repository.dart';
import '../../domain/repositories/meal_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../../domain/usecases/add_composed_meal.dart';
import '../../domain/usecases/add_custom_food.dart';
import '../../domain/usecases/add_manual_meal.dart';
import '../../domain/usecases/add_meal_entry.dart';
import '../../domain/usecases/watch_daily_summary.dart';

class DailyTrackerController extends ChangeNotifier {
  final FoodRepository _foodRepository;
  final ComposedDishRepository _composedDishRepository;
  final MealRepository _mealRepository;
  final SettingsRepository _settingsRepository;
  final UserProfileRepository _userProfileRepository;
  final AddMealEntry _addMealEntryUseCase;
  final AddCustomFood _addCustomFoodUseCase;
  final AddManualMeal _addManualMealUseCase;
  final AddComposedMeal _addComposedMealUseCase;
  final WatchDailySummary _watchDailySummaryUseCase;

  StreamSubscription<DailySummary>? _summarySub;
  StreamSubscription<List<FoodEntity>>? _foodsSub;
  StreamSubscription<List<SavedComposedDishEntity>>? _composedSub;
  StreamSubscription<UserProfileEntity>? _profileSub;

  DateTime _selectedDate = normalizeDay(DateTime.now());
  DailySummary _summary = const DailySummary(
    goalKcal: 2100,
    consumedKcal: 0,
    remainingKcal: 2100,
    proteinGrams: 0,
    carbsGrams: 0,
    fatGrams: 0,
    waterGlasses: 0,
    meals: [],
  );
  List<FoodEntity> _foods = const [];
  List<SavedComposedDishEntity> _savedComposedDishes = const [];
  UserProfileEntity _userProfile = const UserProfileEntity();
  String? _errorMessage;

  DailyTrackerController({
    required FoodRepository foodRepository,
    required ComposedDishRepository composedDishRepository,
    required MealRepository mealRepository,
    required SettingsRepository settingsRepository,
    required UserProfileRepository userProfileRepository,
    required AddMealEntry addMealEntryUseCase,
    required AddCustomFood addCustomFoodUseCase,
    required AddManualMeal addManualMealUseCase,
    required AddComposedMeal addComposedMealUseCase,
    required WatchDailySummary watchDailySummaryUseCase,
  })  : _foodRepository = foodRepository,
        _composedDishRepository = composedDishRepository,
        _mealRepository = mealRepository,
        _settingsRepository = settingsRepository,
        _userProfileRepository = userProfileRepository,
        _addMealEntryUseCase = addMealEntryUseCase,
        _addCustomFoodUseCase = addCustomFoodUseCase,
        _addManualMealUseCase = addManualMealUseCase,
        _addComposedMealUseCase = addComposedMealUseCase,
        _watchDailySummaryUseCase = watchDailySummaryUseCase {
    _subscribeFoods();
    _subscribeComposedDishes();
    _subscribeUserProfile();
    _subscribeSummary(_selectedDate);
  }

  DateTime get selectedDate => _selectedDate;
  DailySummary get summary => _summary;
  List<FoodEntity> get foods => _foods;
  List<SavedComposedDishEntity> get savedComposedDishes => _savedComposedDishes;
  UserProfileEntity get userProfile => _userProfile;
  String? get errorMessage => _errorMessage;

  void _subscribeFoods() {
    _foodsSub?.cancel();
    _foodsSub = _foodRepository.watchFoods().listen((items) {
      _foods = items;
      notifyListeners();
    });
  }

  void _subscribeComposedDishes() {
    _composedSub?.cancel();
    _composedSub = _composedDishRepository.watchComposedDishes().listen((items) {
      _savedComposedDishes = items;
      notifyListeners();
    });
  }

  void _subscribeUserProfile() {
    _profileSub?.cancel();
    _profileSub = _userProfileRepository.watchProfile().listen((profile) {
      _userProfile = profile;
      notifyListeners();
    });
  }

  void _subscribeSummary(DateTime date) {
    _summarySub?.cancel();
    _summarySub = _watchDailySummaryUseCase(date).listen(
          (data) {
        _errorMessage = null;
        _summary = data;
        notifyListeners();
      },
      onError: (Object err) {
        _errorMessage = err.toString();
        notifyListeners();
      },
    );
  }

  void changeDate(DateTime date) {
    _selectedDate = normalizeDay(date);
    _subscribeSummary(_selectedDate);
    notifyListeners();
  }

  Future<void> addMeal({
    required FoodEntity food,
    required double grams,
    required MealType mealType,
    DateTime? date,
  }) async {
    try {
      _errorMessage = null;
      await _addMealEntryUseCase(
        MealEntryEntity(
          food: food,
          grams: grams,
          mealType: mealType,
          consumedAt: date ?? _selectedDate,
        ),
      );
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> addManualMeal({
    required String title,
    required MealType mealType,
    required double grams,
    required double totalKcal,
    double proteinGrams = 0,
    double carbsGrams = 0,
    double fatGrams = 0,
    bool saveToCatalog = false,
    DateTime? date,
  }) async {
    try {
      _errorMessage = null;
      await _addManualMealUseCase(
        ManualMealInput(
          title: title,
          mealType: mealType,
          grams: grams,
          totalKcal: totalKcal,
          proteinGrams: proteinGrams,
          carbsGrams: carbsGrams,
          fatGrams: fatGrams,
          consumedAt: date ?? _selectedDate,
          saveToCatalog: saveToCatalog,
        ),
      );
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> addComposedMeal({
    required String dishName,
    required MealType mealType,
    required List<DishComponentEntity> components,
    bool saveAsReusableFood = false,
    bool saveComposedRecipe = true,
    DateTime? date,
  }) async {
    try {
      _errorMessage = null;
      await _addComposedMealUseCase(
        AddComposedMealInput(
          dishName: dishName,
          mealType: mealType,
          components: components,
          consumedAt: date ?? _selectedDate,
          saveAsReusableFood: saveAsReusableFood,
          saveComposedRecipe: saveComposedRecipe,
        ),
      );
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }


  Future<void> addCustomFood(FoodEntity food) async {
    try {
      _errorMessage = null;
      await _addCustomFoodUseCase(food);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }




  Future<void> deleteMeal(int? id) async {
    if (id == null) return;
    await _mealRepository.deleteMealEntry(id);
  }

  Future<void> saveUserProfileAndGoal({
    required UserProfileEntity profile,
    required double effectiveGoalKcal,
  }) async {
    await _userProfileRepository.saveProfile(
      profile.copyWith(updatedAt: DateTime.now()),
    );
    await _settingsRepository.updateDailyGoal(effectiveGoalKcal);
  }

  Future<void> setWaterGlasses(int glasses) async {
    await _settingsRepository.updateWaterGlasses(_selectedDate, glasses);
  }

  Future<void> incrementWater() async {
    await _settingsRepository.updateWaterGlasses(
      _selectedDate,
      _summary.waterGlasses + 1,
    );
  }

  Future<void> decrementWater() async {
    await _settingsRepository.updateWaterGlasses(
      _selectedDate,
      _summary.waterGlasses - 1,
    );
  }

  @override
  void dispose() {
    _summarySub?.cancel();
    _foodsSub?.cancel();
    _composedSub?.cancel();
    _profileSub?.cancel();
    super.dispose();
  }
}
