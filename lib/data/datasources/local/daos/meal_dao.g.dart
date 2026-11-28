// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_dao.dart';

// ignore_for_file: type=lint
mixin _$MealDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoodsTableTable get foodsTable => attachedDatabase.foodsTable;
  $MealEntriesTableTable get mealEntriesTable =>
      attachedDatabase.mealEntriesTable;
  MealDaoManager get managers => MealDaoManager(this);
}

class MealDaoManager {
  final _$MealDaoMixin _db;
  MealDaoManager(this._db);
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db.attachedDatabase, _db.foodsTable);
  $$MealEntriesTableTableTableManager get mealEntriesTable =>
      $$MealEntriesTableTableTableManager(
        _db.attachedDatabase,
        _db.mealEntriesTable,
      );
}
