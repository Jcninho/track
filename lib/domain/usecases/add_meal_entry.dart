import '../entities/meal_entry_entity.dart';
import '../repositories/meal_repository.dart';

class AddMealEntry {
  final MealRepository mealRepository;

  const AddMealEntry(this.mealRepository);

  Future<void> call(MealEntryEntity entry) async {
    if (entry.grams <= 0) {
      throw ArgumentError('La quantité doit être supérieure à 0 g.');
    }
    await mealRepository.addMealEntry(entry);
  }
}
