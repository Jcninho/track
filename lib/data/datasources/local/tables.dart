import 'package:drift/drift.dart';

class FoodsTable extends Table {
  @override
  String get tableName => 'foods';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get kcalPer100g => real()();
  RealColumn get proteinPer100g => real()();
  RealColumn get carbsPer100g => real()();
  RealColumn get fatPer100g => real()();
  TextColumn get category => text()();
}

class ComposedDishesTable extends Table {
  @override
  String get tableName => 'composed_dishes';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get createdAt => dateTime()();
}

class ComposedDishItemsTable extends Table {
  @override
  String get tableName => 'composed_dish_items';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get dishId => integer()
      .references(ComposedDishesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get foodId =>
      integer().references(FoodsTable, #id, onDelete: KeyAction.cascade)();
  RealColumn get grams => real()();
}

class MealEntriesTable extends Table {
  @override
  String get tableName => 'meal_entries';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get foodId =>
      integer().references(FoodsTable, #id, onDelete: KeyAction.cascade)();
  RealColumn get grams => real()();
  TextColumn get mealType => text()();
  DateTimeColumn get consumedAt => dateTime()();
}

class DailySettingsTable extends Table {
  @override
  String get tableName => 'daily_settings';

  IntColumn get id => integer()();
  RealColumn get dailyGoalKcal => real().withDefault(const Constant(2100.0))();
  IntColumn get waterTargetGlasses => integer().withDefault(const Constant(8))();
  IntColumn get glassVolumeMl => integer().withDefault(const Constant(250))();

  @override
  Set<Column> get primaryKey => {id};
}

class WaterLogsTable extends Table {
  @override
  String get tableName => 'water_logs';

  DateTimeColumn get dayDate => dateTime()();
  IntColumn get glasses => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {dayDate};
}

class UserProfilesTable extends Table {
  @override
  String get tableName => 'user_profiles';

  IntColumn get id => integer()();
  TextColumn get sex => text().withDefault(const Constant('male'))();
  IntColumn get age => integer().withDefault(const Constant(28))();
  RealColumn get weightKg => real().withDefault(const Constant(70.0))();
  RealColumn get heightCm => real().withDefault(const Constant(175.0))();
  TextColumn get activityLevel => text().withDefault(const Constant('light'))();
  TextColumn get weightGoal => text().withDefault(const Constant('maintain'))();
  RealColumn get customDailyGoalKcal => real().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
