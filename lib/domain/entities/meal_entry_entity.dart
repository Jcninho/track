import 'food_entity.dart';

enum MealType {
  petitDejeuner,
  dejeuner,
  diner,
  collation,
}

class MealEntryEntity {
  final int? id;
  final FoodEntity food;
  final double grams;
  final MealType mealType;
  final DateTime consumedAt;

  const MealEntryEntity({
    this.id,
    required this.food,
    required this.grams,
    required this.mealType,
    required this.consumedAt,
  });

  double get totalKcal => (food.kcalPer100g * grams) / 100.0;
  double get totalProtein => (food.proteinPer100g * grams) / 100.0;
  double get totalCarbs => (food.carbsPer100g * grams) / 100.0;
  double get totalFat => (food.fatPer100g * grams) / 100.0;
}
