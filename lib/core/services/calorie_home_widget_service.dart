import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

class CalorieHomeWidgetService {
  static const String androidWidgetName = 'CalorieWidgetProvider';
  final String? androidPackageName;

  const CalorieHomeWidgetService({this.androidPackageName});

  Future<void> updateSummary({
    required double consumedKcal,
    required double goalKcal,
    required double remainingKcal,
    required int waterGlasses,
    required int waterTargetGlasses,
  }) async {
    final safeGoal = goalKcal <= 0 ? 2100.0 : goalKcal;
    final consumedInt = consumedKcal.round();
    final goalInt = safeGoal.round();
    final remainingInt = remainingKcal.round();
    final percent = ((consumedKcal / safeGoal) * 100).clamp(0, 100).round();

    try {
      await Future.wait([
        HomeWidget.saveWidgetData<int>('consumed_kcal', consumedInt),
        HomeWidget.saveWidgetData<int>('goal_kcal', goalInt),
        HomeWidget.saveWidgetData<int>('remaining_kcal', remainingInt),
        HomeWidget.saveWidgetData<int>('progress_percent', percent),
        HomeWidget.saveWidgetData<int>('water_glasses', waterGlasses),
        HomeWidget.saveWidgetData<int>('water_target', waterTargetGlasses),
      ]);

      await HomeWidget.updateWidget(
        name: androidWidgetName,
        androidName: androidWidgetName,
        qualifiedAndroidName: androidPackageName != null
            ? '$androidPackageName.$androidWidgetName'
            : null,
      );
    } catch (e, st) {
      debugPrint('CalorieHomeWidgetService error: $e\n$st');
    }
  }
}
