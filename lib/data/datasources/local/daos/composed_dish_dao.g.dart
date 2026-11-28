// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'composed_dish_dao.dart';

// ignore_for_file: type=lint
mixin _$ComposedDishDaoMixin on DatabaseAccessor<AppDatabase> {
  $ComposedDishesTableTable get composedDishesTable =>
      attachedDatabase.composedDishesTable;
  $FoodsTableTable get foodsTable => attachedDatabase.foodsTable;
  $ComposedDishItemsTableTable get composedDishItemsTable =>
      attachedDatabase.composedDishItemsTable;
  ComposedDishDaoManager get managers => ComposedDishDaoManager(this);
}

class ComposedDishDaoManager {
  final _$ComposedDishDaoMixin _db;
  ComposedDishDaoManager(this._db);
  $$ComposedDishesTableTableTableManager get composedDishesTable =>
      $$ComposedDishesTableTableTableManager(
        _db.attachedDatabase,
        _db.composedDishesTable,
      );
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db.attachedDatabase, _db.foodsTable);
  $$ComposedDishItemsTableTableTableManager get composedDishItemsTable =>
      $$ComposedDishItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.composedDishItemsTable,
      );
}
