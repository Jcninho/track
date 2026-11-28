import 'dish_component_entity.dart';

class SavedComposedDishEntity {
  final int? id;
  final String name;
  final List<DishComponentEntity> components;
  final DateTime createdAt;

  const SavedComposedDishEntity({
    this.id,
    required this.name,
    required this.components,
    required this.createdAt,
  });

  double get totalGrams =>
      components.fold<double>(0, (sum, item) => sum + item.grams);

  double get totalKcal =>
      components.fold<double>(0, (sum, item) => sum + item.kcal);

  double get totalProtein =>
      components.fold<double>(0, (sum, item) => sum + item.proteinGrams);

  double get totalCarbs =>
      components.fold<double>(0, (sum, item) => sum + item.carbsGrams);

  double get totalFat =>
      components.fold<double>(0, (sum, item) => sum + item.fatGrams);
}
