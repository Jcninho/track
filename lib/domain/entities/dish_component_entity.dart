import 'food_entity.dart';

class DishComponentEntity {
  final FoodEntity ingredient;
  final double grams;

  const DishComponentEntity({
    required this.ingredient,
    required this.grams,
  });

  double get kcal => (ingredient.kcalPer100g * grams) / 100.0;
  double get proteinGrams => (ingredient.proteinPer100g * grams) / 100.0;
  double get carbsGrams => (ingredient.carbsPer100g * grams) / 100.0;
  double get fatGrams => (ingredient.fatPer100g * grams) / 100.0;
}
