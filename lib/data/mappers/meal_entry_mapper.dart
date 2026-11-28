import 'package:drift/drift.dart';

import '../../domain/entities/meal_entry_entity.dart';
import '../datasources/local/app_database.dart';
import 'food_mapper.dart';

MealType _parseMealType(String raw) {
  return MealType.values.firstWhere(
        (e) => e.name == raw,
    orElse: () => MealType.dejeuner,
  );
}

extension MealEntryJoinedMapper on TypedResult {
  MealEntryEntity toMealEntryEntity(AppDatabase db) {
    final entry = readTable(db.mealEntriesTable);
    final food = readTable(db.foodsTable).toEntity();

    return MealEntryEntity(
      id: entry.id,
      food: food,
      grams: entry.grams,
      mealType: _parseMealType(entry.mealType),
      consumedAt: entry.consumedAt,
    );
  }
}
