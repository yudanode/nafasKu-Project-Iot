import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/live_breath_data.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/providers/sensor_provider.dart';
import '../../../widgets/summary_card.dart';

enum ChartRange { sec30, min1, min5 }

/// Layar Grafik napas (F3) — menampilkan grafik besar dan ringkasan metrik.
class GrafikNapasScreen extends ConsumerStatefulWidget {
  const GrafikNapasScreen({super.key});

  @override
  ConsumerState<GrafikNapasScreen> createState() => _GrafikNapasScreenState();
}

class _GrafikNapasScreenState extends ConsumerState<GrafikNapasScreen> {
  ChartRange _selectedRange = ChartRange.sec30;

  int get _maxSeconds {
    switch (_selectedRange) {
      case ChartRange.sec30:
        return 30;
      case ChartRange.min1:
        return 60;
      case ChartRange.min5:
        return 300;
    }
  }

  String get _rangeLabel {
    switch (_selectedRange) {
      case ChartRange.sec30:
        return '30 detik terakhir';
      case ChartRange.min1:
        return '1 menit terakhir';
      case ChartRange.min5:
        return '5 menit terakhir';
    }
  }

  List<String> get _bottomLabels {
    switch (_selectedRange) {
      case ChartRange.sec30:
        return ['-30 dtk', '-20 dtk', '-10 dtk', 'Sekarang'];
      case ChartRange.min1:
        return ['-60 dtk', '-40 dtk', '-20 dtk', 'Sekarang'];
      case ChartRange.min5:
        return ['-5 mnt', '-3 mnt', '-1 mnt', 'Sekarang'];
    }
  }

  @override
  Widget build(BuildContext context) {
    final liveAsync = ref.watch(liveBreathDataProvider);
    final historyAsync = ref.watch(liveBreathHistoryProvider);

    final currentGelombang = liveAsync.value?.gelombang ?? [];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Header dengan tombol kembali bulat
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.textPrimary,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Grafik napas',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 2. Chip Pilihan Rentang Waktu
              Row(
                children: [
                  Expanded(child: _buildRangeChip('30 dtk', ChartRange.sec30)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildRangeChip('1 mnt', ChartRange.min1)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildRangeChip('5 mnt', ChartRange.min5)),
                ],
              ),
              const SizedBox(height: 20),

              // 3. Kartu Grafik Gelombang Napas Besar
              _buildChartCard(currentGelombang),
              const SizedBox(height: 24),

              // 4. Section Ringkasan
              historyAsync.when(
                data: (history) => _buildSummarySection(history),
                loading: () => _buildSummarySection([]),
                error: (err, stack) => _buildSummarySection([]),
              ),
              const SizedBox(height: 24),

              // 5. Footer teks wajib
              const Text(
                'Prototipe pemantauan, bukan alat medis.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRangeChip(String label, ChartRange range) {
    final isSelected = _selectedRange == range;

    return GestureDetector(
      onTap: () => setState(() => _selectedRange = range),
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildChartCard(List<double> gelombang) {
    return Container(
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Gelombang napas',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Sinyal sensor dada',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.statusNormal,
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
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: gelombang.isEmpty
                ? const Center(child: Text('Menunggu data...'))
                : LineChart(_buildChartData(gelombang)),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _bottomLabels.map((lbl) {
              return Text(
                lbl,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Waktu (detik)',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  LineChartData _buildChartData(List<double> gelombang) {
    final spots = <FlSpot>[];
    for (int i = 0; i < gelombang.length; i++) {
      spots.add(FlSpot(i.toDouble(), gelombang[i]));
    }

    final minY = gelombang.reduce(min);
    final maxY = gelombang.reduce(max);
    final delta = (maxY - minY) == 0 ? 1.0 : (maxY - minY);

    return LineChartData(
      lineTouchData: const LineTouchData(enabled: false),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        drawHorizontalLine: true,
        getDrawingHorizontalLine: (_) => const FlLine(
          color: Color(0xFFF3F4F6),
          strokeWidth: 1,
        ),
        getDrawingVerticalLine: (_) => const FlLine(
          color: Color(0xFFF3F4F6),
          strokeWidth: 1,
        ),
      ),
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
          color: AppColors.primary,
          barWidth: 2.5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
        ),
      ],
    );
  }

  Widget _buildSummarySection(List<LiveBreathData> history) {
    // Filter history sesuai rentang maxSeconds
    final recentHistory = history.length > _maxSeconds
        ? history.sublist(history.length - _maxSeconds)
        : history;

    // Hitung hanya titik yang valid=true
    final validPoints = recentHistory
        .where((e) => e.valid && e.lajuNapasan != null)
        .map((e) => e.lajuNapasan!)
        .toList();

    String terendahStr = '--';
    String tertinggiStr = '--';
    String rataRataStr = '--';

    if (validPoints.isNotEmpty) {
      final minVal = validPoints.reduce(min);
      final maxVal = validPoints.reduce(max);
      final avgVal = validPoints.reduce((a, b) => a + b) / validPoints.length;

      terendahStr = '$minVal';
      tertinggiStr = '$maxVal';
      rataRataStr = '${avgVal.round()}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Ringkasan',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              _rangeLabel,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                label: 'Terendah',
                value: terendahStr,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SummaryCard(
                label: 'Tertinggi',
                value: tertinggiStr,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SummaryCard.rataRata(
                value: rataRataStr,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
