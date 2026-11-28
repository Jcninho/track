import '../entities/dish_component_entity.dart';
import '../entities/saved_composed_dish_entity.dart';

abstract class ComposedDishRepository {
  Stream<List<SavedComposedDishEntity>> watchComposedDishes();
  Future<int> saveComposedDish({
    required String name,
    required List<DishComponentEntity> components,
  });
  Future<void> deleteComposedDish(int id);
}
