import '../entities/dish_component_entity.dart';
import '../entities/food_entity.dart';
import '../entities/meal_entry_entity.dart';
import '../repositories/composed_dish_repository.dart';
import '../repositories/food_repository.dart';
import '../repositories/meal_repository.dart';

class AddComposedMealInput {
  final String dishName;
  final MealType mealType;
  final List<DishComponentEntity> components;
  final DateTime consumedAt;
  final bool saveAsReusableFood;
  final bool saveComposedRecipe;

  const AddComposedMealInput({
    required this.dishName,
    required this.mealType,
    required this.components,
    required this.consumedAt,
    this.saveAsReusableFood = false,
    this.saveComposedRecipe = true,
  });
}

class AddComposedMeal {
  final MealRepository mealRepository;
  final FoodRepository foodRepository;
  final ComposedDishRepository composedDishRepository;

  const AddComposedMeal({
    required this.mealRepository,
    required this.foodRepository,
    required this.composedDishRepository,
  });

  Future<void> call(AddComposedMealInput input) async {
    final name = input.dishName.trim();
    if (name.isEmpty) {
      throw ArgumentError('Veuillez donner un nom au plat.');
    }
    if (input.components.isEmpty) {
      throw ArgumentError('Ajoutez au moins un ingrédient au plat.');
    }

    final totalGrams =
    input.components.fold<double>(0, (sum, c) => sum + c.grams);
    if (totalGrams <= 0) {
      throw ArgumentError('Le poids total des ingrédients doit être supérieur à 0 g.');
    }

    final totalKcal = input.components.fold<double>(0, (s, c) => s + c.kcal);
    final totalProtein =
    input.components.fold<double>(0, (s, c) => s + c.proteinGrams);
    final totalCarbs =
    input.components.fold<double>(0, (s, c) => s + c.carbsGrams);
    final totalFat =
    input.components.fold<double>(0, (s, c) => s + c.fatGrams);

    final factorFor100g = 100.0 / totalGrams;
    final ingredientsSummary = input.components
        .map((c) => '${c.ingredient.name} (${c.grams.round()}g)')
        .join(' + ');

    final composedFood = FoodEntity(
      name: '$name ($ingredientsSummary)',
      kcalPer100g: totalKcal * factorFor100g,
      proteinPer100g: totalProtein * factorFor100g,
      carbsPer100g: totalCarbs * factorFor100g,
      fatPer100g: totalFat * factorFor100g,
      category: 'Plats composés',
    );

    if (input.saveComposedRecipe) {
      await composedDishRepository.saveComposedDish(
        name: name,
        components: input.components,
      );
    }

    if (input.saveAsReusableFood) {
      await foodRepository.addFood(composedFood);
    }

    await mealRepository.addMealEntry(
      MealEntryEntity(
        food: composedFood,
        grams: totalGrams,
        mealType: input.mealType,
        consumedAt: input.consumedAt,
      ),
    );
  }
}
