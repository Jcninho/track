import '../../../core/utils/date_utils.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/local/app_database.dart';
import '../datasources/local/daos/meal_dao.dart';
import '../mappers/food_mapper.dart';
import '../mappers/meal_entry_mapper.dart';

class MealRepositoryImpl implements MealRepository {
  final MealDao dao;
  final AppDatabase db;

  const MealRepositoryImpl({
    required this.dao,
    required this.db,
  });

  @override
  Stream<List<MealEntryEntity>> watchMealsForDate(DateTime date) {
    return watchMealsInRange(normalizeDay(date), endOfDay(date));
  }

  @override
  Stream<List<MealEntryEntity>> watchMealsInRange(DateTime start, DateTime end) {
    return dao.watchMealsInRangeRows(start, end).map(
          (rows) => rows.map((row) => row.toMealEntryEntity(db)).toList(),
    );
  }

  @override
  Future<void> addMealEntry(MealEntryEntity entry) async {
    await dao.insertMealWithOptionalFood(
      existingFoodId: entry.food.id,
      newFoodCompanion:
      entry.food.id == null ? entry.food.toCompanion() : null,
      grams: entry.grams,
      mealType: entry.mealType.name,
      consumedAt: entry.consumedAt,
    );
  }

  @override
  Future<void> deleteMealEntry(int id) async {
    await dao.deleteMealEntryById(id);
  }
}
