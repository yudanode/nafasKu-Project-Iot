import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../widgets/metric_card.dart';

/// Baris 3 kartu metrik kecil (Kualitas sinyal, Gerakan, Keteraturan).
class PantauMetricsRow extends StatelessWidget {
  final bool valid;
  final String gerakan;
  final String keteraturan;

  const PantauMetricsRow({
    super.key,
    required this.valid,
    required this.gerakan,
    required this.keteraturan,
  });

  @override
  Widget build(BuildContext context) {
    final isBergerak = gerakan.toLowerCase() == 'bergerak';
    final isTeratur = keteraturan.toLowerCase() == 'teratur';

    return Row(
      children: [
        // Kartu Kualitas sinyal
        Expanded(
          child: MetricCard(
            icon: Icons.bar_chart_rounded,
            label: 'Kualitas sinyal',
            value: valid ? 'Valid' : 'Tidak valid',
            iconColor: valid ? AppColors.statusNormal : AppColors.statusInvalid,
            valueColor: valid ? AppColors.statusNormal : AppColors.statusInvalid,
          ),
        ),
        const SizedBox(width: 10),
        // Kartu Gerakan
        Expanded(
          child: MetricCard(
            icon: Icons.show_chart_rounded,
            label: 'Gerakan',
            value: isBergerak ? 'Bergerak' : 'Diam',
            iconColor: isBergerak ? AppColors.statusLambatCepat : AppColors.primary,
            valueColor: isBergerak ? AppColors.statusLambatCepat : AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 10),
        // Kartu Keteraturan
        Expanded(
          child: MetricCard(
            icon: Icons.sync_alt_rounded,
            label: 'Keteraturan',
            value: isTeratur ? 'Teratur' : 'Tidak teratur',
            iconColor: isTeratur ? AppColors.primary : AppColors.statusLambatCepat,
            valueColor: isTeratur ? AppColors.textPrimary : AppColors.statusLambatCepat,
          ),
        ),
      ],
    );
  }
}
