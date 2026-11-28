
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'food_dao.g.dart';

@DriftAccessor(tables: [FoodsTable])
class FoodDao extends DatabaseAccessor<AppDatabase> with _$FoodDaoMixin {
  FoodDao(super.db);

  Stream<List<FoodsTableData>> watchAllFoods() {
    final query = select(foodsTable)
      ..orderBy([
            (t) => OrderingTerm.asc(t.category),
            (t) => OrderingTerm.asc(t.name),
      ]);
    return query.watch();
  }

  Future<int> insertFood(FoodsTableCompanion companion) {
    return into(foodsTable).insert(companion);
  }
}
