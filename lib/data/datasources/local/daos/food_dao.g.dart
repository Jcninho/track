// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_dao.dart';

// ignore_for_file: type=lint
mixin _$FoodDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoodsTableTable get foodsTable => attachedDatabase.foodsTable;
  FoodDaoManager get managers => FoodDaoManager(this);
}

class FoodDaoManager {
  final _$FoodDaoMixin _db;
  FoodDaoManager(this._db);
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db.attachedDatabase, _db.foodsTable);
}
