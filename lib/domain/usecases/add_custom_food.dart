import '../entities/food_entity.dart';
import '../repositories/food_repository.dart';

class AddCustomFood {
  final FoodRepository foodRepository;

  const AddCustomFood(this.foodRepository);

  Future<void> call(FoodEntity food) async {
    if (food.name.trim().isEmpty) {
      throw ArgumentError('Le nom de l\'aliment ou du plat est obligatoire.');
    }
    if (food.kcalPer100g < 0 ||
        food.proteinPer100g < 0 ||
        food.carbsPer100g < 0 ||
        food.fatPer100g < 0) {
      throw ArgumentError('Les valeurs nutritionnelles ne peuvent pas être négatives.');
    }
    await foodRepository.addFood(
      FoodEntity(
        id: food.id,
        name: food.name.trim(),
        kcalPer100g: food.kcalPer100g,
        proteinPer100g: food.proteinPer100g,
        carbsPer100g: food.carbsPer100g,
        fatPer100g: food.fatPer100g,
        category: food.category.trim().isEmpty ? 'Autres plats' : food.category.trim(),
      ),
    );
  }
}
