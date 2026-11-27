import 'package:material_ui/material_ui.dart';
import '../core/theme/app_theme.dart';

/// Kartu ringkasan metrik (misal: Terendah, Tertinggi, Rata-rata).
class SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color backgroundColor;
  final Color valueColor;
  final Color labelColor;

  const SummaryCard({
    super.key,
    required this.label,
    required this.value,
    this.unit = 'napas/menit',
    this.backgroundColor = Colors.white,
    this.valueColor = AppColors.textPrimary,
    this.labelColor = AppColors.textSecondary,
  });

  /// Factory untuk kartu Rata-rata dengan permukaan mint.
  factory SummaryCard.rataRata({
    required String value,
    String unit = 'napas/menit',
  }) {
    return SummaryCard(
      label: 'Rata-rata',
      value: value,
      unit: unit,
      backgroundColor: const Color(0xFFE6F4F1),
      valueColor: AppColors.primary,
      labelColor: AppColors.primary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 30,
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            unit,
            style: TextStyle(
              color: labelColor.withValues(alpha: 0.8),
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
