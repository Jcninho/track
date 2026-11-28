import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'meal_dao.g.dart';

@DriftAccessor(tables: [MealEntriesTable, FoodsTable])
class MealDao extends DatabaseAccessor<AppDatabase> with _$MealDaoMixin {
  MealDao(super.db);

  Stream<List<TypedResult>> watchMealsInRangeRows(DateTime start, DateTime end) {
    final query = select(mealEntriesTable).join([
      innerJoin(
        foodsTable,
        foodsTable.id.equalsExp(mealEntriesTable.foodId),
      ),
    ])
      ..where(
        mealEntriesTable.consumedAt.isBiggerOrEqualValue(start) &
        mealEntriesTable.consumedAt.isSmallerOrEqualValue(end),
      )
      ..orderBy([OrderingTerm.asc(mealEntriesTable.consumedAt)]);

    return query.watch();
  }

  Future<int> insertMealWithOptionalFood({
    required int? existingFoodId,
    required FoodsTableCompanion? newFoodCompanion,
    required double grams,
    required String mealType,
    required DateTime consumedAt,
  }) {
    return transaction(() async {
      final foodId = existingFoodId ??
          await into(foodsTable).insert(newFoodCompanion!);

      return into(mealEntriesTable).insert(
        MealEntriesTableCompanion.insert(
          foodId: foodId,
          grams: grams,
          mealType: mealType,
          consumedAt: consumedAt,
        ),
      );
    });
  }

  Future<int> deleteMealEntryById(int id) {
    return (delete(mealEntriesTable)..where((t) => t.id.equals(id))).go();
  }
}
