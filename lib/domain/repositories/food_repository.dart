import '../entities/food_entity.dart';

abstract class FoodRepository {
  Stream<List<FoodEntity>> watchFoods();
  Future<int> addFood(FoodEntity food);
}
