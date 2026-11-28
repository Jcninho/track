import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class HydrationCard extends StatelessWidget {
  final int glasses;
  final int targetGlasses;
  final int glassVolumeMl;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const HydrationCard({
    super.key,
    required this.glasses,
    this.targetGlasses = 8,
    this.glassVolumeMl = 250,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final safeTarget = targetGlasses <= 0 ? 8 : targetGlasses;
    final progress = (glasses / safeTarget).clamp(0.0, 1.0);
    final totalMl = glasses * glassVolumeMl;
    final targetMl = safeTarget * glassVolumeMl;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Text('💧', style: TextStyle(fontSize: 18)),
                    SizedBox(width: 8),
                    Text(
                      'Hydratation',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.waterLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$totalMl / $targetMl ml',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.water,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$glasses / $safeTarget verres ($glassVolumeMl ml)',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Row(
                  children: [
                    IconButton.filledTonal(
                      tooltip: 'Retirer un verre',
                      onPressed: glasses > 0 ? onDecrement : null,
                      icon: const Icon(Icons.remove_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.background,
                        foregroundColor: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      tooltip: 'Ajouter un verre',
                      onPressed: onIncrement,
                      icon: const Icon(Icons.add_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.water,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.background,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.water),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
