import '../../domain/entities/food_entity.dart';
import '../../domain/entities/meal_entry_entity.dart';

String mealTypeLabel(MealType type) {
  switch (type) {
    case MealType.petitDejeuner:
      return 'Petit-déjeuner';
    case MealType.dejeuner:
      return 'Déjeuner';
    case MealType.diner:
      return 'Dîner';
    case MealType.collation:
      return 'Collation';
  }
}

String mealTypeEmoji(MealType type) {
  switch (type) {
    case MealType.petitDejeuner:
      return '🌅';
    case MealType.dejeuner:
      return '☀️';
    case MealType.diner:
      return '🌙';
    case MealType.collation:
      return '🍎';
  }
}

String categoryEmoji(String category) {
  final normalized = category.trim().toLowerCase();
  if (normalized.contains('plat') || normalized.contains('compos')) {
    return '🍲';
  }
  if (normalized.contains('viande') ||
      normalized.contains('poisson') ||
      normalized.contains('prot')) {
    return '🍗';
  }
  if (normalized.contains('légume') ||
      normalized.contains('legume') ||
      normalized.contains('salade')) {
    return '🥗';
  }
  if (normalized.contains('féculent') ||
      normalized.contains('feculent') ||
      normalized.contains('riz') ||
      normalized.contains('céréale')) {
    return '🍚';
  }
  if (normalized.contains('fruit') || normalized.contains('grasse')) {
    return '🥑';
  }
  if (normalized.contains('manuel')) {
    return '✍️';
  }
  return '🍴';
}

Map<String, List<FoodEntity>> groupFoodsByType(List<FoodEntity> foods) {
  final grouped = <String, List<FoodEntity>>{};

  for (final food in foods) {
    final key =
    food.category.trim().isEmpty ? 'Autres plats' : food.category.trim();
    grouped.putIfAbsent(key, () => []).add(food);
  }

  final sortedKeys = grouped.keys.toList()
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

  final sortedMap = <String, List<FoodEntity>>{};
  for (final key in sortedKeys) {
    final items = grouped[key]!
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    sortedMap[key] = items;
  }

  return sortedMap;
}
