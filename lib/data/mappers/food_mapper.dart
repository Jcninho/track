import 'package:drift/drift.dart';
import '../../domain/entities/food_entity.dart';
import '../datasources/local/app_database.dart';

extension FoodRowMapper on FoodsTableData {
  FoodEntity toEntity() {
    return FoodEntity(
      id: id,
      name: name,
      kcalPer100g: kcalPer100g,
      proteinPer100g: proteinPer100g,
      carbsPer100g: carbsPer100g,
      fatPer100g: fatPer100g,
      category: category,
    );
  }
}

extension FoodEntityMapper on FoodEntity {
  FoodsTableCompanion toCompanion({bool includeId = false}) {
    return FoodsTableCompanion.insert(
      id: includeId && id != null ? Value(id!) : const Value.absent(),
      name: name,
      kcalPer100g: kcalPer100g,
      proteinPer100g: proteinPer100g,
      carbsPer100g: carbsPer100g,
      fatPer100g: fatPer100g,
      category: category,
    );
  }
}
