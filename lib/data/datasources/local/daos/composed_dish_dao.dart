
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'composed_dish_dao.g.dart';

class ComposedDishWithRows {
  final ComposedDishesTableData dish;
  final List<TypedResult> itemRows;

  const ComposedDishWithRows({
    required this.dish,
    required this.itemRows,
  });
}

@DriftAccessor(tables: [ComposedDishesTable, ComposedDishItemsTable, FoodsTable])
class ComposedDishDao extends DatabaseAccessor<AppDatabase>
    with _$ComposedDishDaoMixin {
  ComposedDishDao(super.db);

  Stream<List<ComposedDishWithRows>> watchAllComposedDishes() {
    final dishesQuery = select(composedDishesTable)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);

    return dishesQuery.watch().asyncMap((dishRows) async {
      final results = <ComposedDishWithRows>[];

      for (final dish in dishRows) {
        final itemsQuery = select(composedDishItemsTable).join([
          innerJoin(
            foodsTable,
            foodsTable.id.equalsExp(composedDishItemsTable.foodId),
          ),
        ])..where(composedDishItemsTable.dishId.equals(dish.id));

        final rows = await itemsQuery.get();
        results.add(ComposedDishWithRows(dish: dish, itemRows: rows));
      }

      return results;
    });
  }

  Future<int> insertComposedDishWithItems({
    required String name,
    required DateTime createdAt,
    required List<({int? foodId, FoodsTableCompanion? newFood, double grams})>
    items,
  }) {
    return transaction(() async {
      final dishId = await into(composedDishesTable).insert(
        ComposedDishesTableCompanion.insert(
          name: name,
          createdAt: createdAt,
        ),
      );

      for (final item in items) {
        final resolvedFoodId = item.foodId ??
            await into(foodsTable).insert(item.newFood!);

        await into(composedDishItemsTable).insert(
          ComposedDishItemsTableCompanion.insert(
            dishId: dishId,
            foodId: resolvedFoodId,
            grams: item.grams,
          ),
        );
      }

      return dishId;
    });
  }

  Future<int> deleteComposedDishById(int id) {
    return (delete(composedDishesTable)..where((t) => t.id.equals(id))).go();
  }
}
