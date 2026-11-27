import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

import '../screens/grafik_napas_screen.dart';

/// Kartu grafik gelombang napas langsung dengan fl_chart.
class GelombangNapasCard extends StatelessWidget {
  final List<double> gelombang;
  final bool valid;

  const GelombangNapasCard({
    super.key,
    required this.gelombang,
    required this.valid,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const GrafikNapasScreen(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Gelombang napas',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: valid ? AppColors.statusNormal : AppColors.statusInvalid,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Langsung',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 90,
            child: gelombang.isEmpty
                ? const Center(child: Text('Menunggu data...'))
                : LineChart(
                    _buildChartData(),
                  ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '15 dtk lalu',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              Text(
                'Sekarang',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

  LineChartData _buildChartData() {
    final spots = <FlSpot>[];
    for (int i = 0; i < gelombang.length; i++) {
      spots.add(FlSpot(i.toDouble(), gelombang[i]));
    }

    final minY = gelombang.reduce(min);
    final maxY = gelombang.reduce(max);
    final delta = (maxY - minY) == 0 ? 1.0 : (maxY - minY);

    return LineChartData(
      lineTouchData: const LineTouchData(enabled: false),
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: (gelombang.length - 1).toDouble(),
      minY: minY - (delta * 0.1),
      maxY: maxY + (delta * 0.1),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: valid ? AppColors.primary : AppColors.statusInvalid,
          barWidth: 2.5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
        ),
      ],
    );
  }
}
