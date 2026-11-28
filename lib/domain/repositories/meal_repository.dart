import '../entities/meal_entry_entity.dart';

abstract class MealRepository {
  Stream<List<MealEntryEntity>> watchMealsForDate(DateTime date);
  Stream<List<MealEntryEntity>> watchMealsInRange(DateTime start, DateTime end);
  Future<void> addMealEntry(MealEntryEntity entry);
  Future<void> deleteMealEntry(int id);
}
