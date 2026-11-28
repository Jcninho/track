import '../../domain/entities/food_entity.dart';
import '../../domain/repositories/food_repository.dart';
import '../datasources/local/daos/food_dao.dart';
import '../mappers/food_mapper.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodDao dao;

  const FoodRepositoryImpl(this.dao);

  @override
  Stream<List<FoodEntity>> watchFoods() {
    return dao.watchAllFoods().map(
          (rows) => rows.map((r) => r.toEntity()).toList(),
    );
  }

  @override
  Future<int> addFood(FoodEntity food) {
    return dao.insertFood(food.toCompanion());
  }
}
