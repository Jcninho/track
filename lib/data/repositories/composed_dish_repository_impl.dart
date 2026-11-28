import '../../domain/entities/dish_component_entity.dart';
import '../../domain/entities/saved_composed_dish_entity.dart';
import '../../domain/repositories/composed_dish_repository.dart';
import '../datasources/local/app_database.dart';
import '../datasources/local/daos/composed_dish_dao.dart';
import '../mappers/food_mapper.dart';

class ComposedDishRepositoryImpl implements ComposedDishRepository {
  final ComposedDishDao dao;
  final AppDatabase db;

  const ComposedDishRepositoryImpl({
    required this.dao,
    required this.db,
  });

  @override
  Stream<List<SavedComposedDishEntity>> watchComposedDishes() {
    return dao.watchAllComposedDishes().map((dishGroups) {
      return dishGroups.map((group) {
        final components = group.itemRows.map((row) {
          final item = row.readTable(db.composedDishItemsTable);
          final food = row.readTable(db.foodsTable).toEntity();
          return DishComponentEntity(
            ingredient: food,
            grams: item.grams,
          );
        }).toList();

        return SavedComposedDishEntity(
          id: group.dish.id,
          name: group.dish.name,
          components: components,
          createdAt: group.dish.createdAt,
        );
      }).toList();
    });
  }

  @override
  Future<int> saveComposedDish({
    required String name,
    required List<DishComponentEntity> components,
  }) {
    final mappedItems = components
        .map(
          (c) => (
      foodId: c.ingredient.id,
      newFood: c.ingredient.id == null ? c.ingredient.toCompanion() : null,
      grams: c.grams,
      ),
    )
        .toList();

    return dao.insertComposedDishWithItems(
      name: name.trim(),
      createdAt: DateTime.now(),
      items: mappedItems,
    );
  }

  @override
  Future<void> deleteComposedDish(int id) async {
    await dao.deleteComposedDishById(id);
  }
}
