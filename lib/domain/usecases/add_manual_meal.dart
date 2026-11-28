import '../entities/food_entity.dart';
import '../entities/meal_entry_entity.dart';
import '../repositories/food_repository.dart';
import '../repositories/meal_repository.dart';

class ManualMealInput {
  final String title;
  final MealType mealType;
  final double grams;
  final double totalKcal;
  final double proteinGrams;
  final double carbsGrams;
  final double fatGrams;
  final DateTime consumedAt;
  final bool saveToCatalog;
  final String category;

  const ManualMealInput({
    required this.title,
    required this.mealType,
    required this.grams,
    required this.totalKcal,
    this.proteinGrams = 0,
    this.carbsGrams = 0,
    this.fatGrams = 0,
    required this.consumedAt,
    this.saveToCatalog = false,
    this.category = 'Manuel',
  });
}

class AddManualMeal {
  final MealRepository mealRepository;
  final FoodRepository foodRepository;

  const AddManualMeal({
    required this.mealRepository,
    required this.foodRepository,
  });

  Future<void> call(ManualMealInput input) async {
    final cleanTitle = input.title.trim();
    if (cleanTitle.isEmpty) {
      throw ArgumentError('Veuillez saisir le nom du repas ou de la collation.');
    }
    if (input.grams <= 0) {
      throw ArgumentError('La quantité doit être supérieure à 0 g.');
    }
    if (input.totalKcal < 0 ||
        input.proteinGrams < 0 ||
        input.carbsGrams < 0 ||
        input.fatGrams < 0) {
      throw ArgumentError('Les valeurs nutritionnelles ne peuvent pas être négatives.');
    }

    final factorFor100g = 100.0 / input.grams;
    final foodEntity = FoodEntity(
      name: cleanTitle,
      kcalPer100g: input.totalKcal * factorFor100g,
      proteinPer100g: input.proteinGrams * factorFor100g,
      carbsPer100g: input.carbsGrams * factorFor100g,
      fatPer100g: input.fatGrams * factorFor100g,
      category: input.category.trim().isEmpty ? 'Manuel' : input.category.trim(),
    );

    if (input.saveToCatalog) {
      await foodRepository.addFood(foodEntity);
    }

    await mealRepository.addMealEntry(
      MealEntryEntity(
        food: foodEntity,
        grams: input.grams,
        mealType: input.mealType,
        consumedAt: input.consumedAt,
      ),
    );
  }
}
