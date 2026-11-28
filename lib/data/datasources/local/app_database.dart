import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'daos/composed_dish_dao.dart';
import 'daos/food_dao.dart';
import 'daos/meal_dao.dart';
import 'daos/settings_and_water_dao.dart';
import 'daos/user_profile_dao.dart';
import 'seed_foods.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    FoodsTable,
    ComposedDishesTable,
    ComposedDishItemsTable,
    MealEntriesTable,
    DailySettingsTable,
    WaterLogsTable,
    UserProfilesTable,
  ],
  daos: [
    FoodDao,
    ComposedDishDao,
    MealDao,
    SettingsAndWaterDao,
    UserProfileDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await into(dailySettingsTable).insert(
        DailySettingsTableCompanion.insert(id: const Value(1)),
      );
      await into(userProfilesTable).insert(
        UserProfilesTableCompanion.insert(id: const Value(1)),
      );
      await batch((b) {
        b.insertAll(foodsTable, initialSeedFoods);
      });
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final folder = await getApplicationDocumentsDirectory();
    final file = File(p.join(folder.path, 'nutrisuivi_v1.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
