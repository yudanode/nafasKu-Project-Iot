import 'dart:math';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../widgets/status_chip.dart';

/// Kartu utama yang menampilkan laju napas saat ini dengan cincin indikator.
class LajuNapasCard extends StatelessWidget {
  final int? lajuNapas;
  final bool valid;
  final String kategori;

  const LajuNapasCard({
    super.key,
    required this.lajuNapas,
    required this.valid,
    required this.kategori,
  });

  @override
  Widget build(BuildContext context) {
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
          const Text(
            'Laju napas saat ini',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: SizedBox(
              width: 190,
              height: 190,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(190, 190),
                    painter: _RingPainter(
                      isValid: valid,
                      value: lajuNapas ?? 0,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        valid && lajuNapas != null ? '$lajuNapas' : '--',
                        style: TextStyle(
                          color: valid ? AppColors.textPrimary : AppColors.statusInvalid,
                          fontSize: 54,
                          fontWeight: FontWeight.w800,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'napas/menit',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildStatusChip(),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    if (!valid) {
      return StatusChip.tidakValid();
    }
    switch (kategori.toLowerCase()) {
      case 'lambat':
        return StatusChip.peringatan(label: 'Lambat');
      case 'cepat':
        return StatusChip.peringatan(label: 'Cepat');
      case 'normal':
      default:
        return StatusChip.normal();
    }
  }
}

class _RingPainter extends CustomPainter {
  final bool isValid;
  final int value;

  _RingPainter({
    required this.isValid,
    required this.value,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 12) / 2;
    const strokeWidth = 5.0;

    final backgroundPaint = Paint()
      ..color = isValid ? const Color(0xFFE6F4F1) : const Color(0xFFE5E7EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = isValid ? AppColors.primary : AppColors.statusInvalid
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Gambar lingkaran latar
    canvas.drawCircle(center, radius, backgroundPaint);

    // Arc di bagian atas hingga samping sesuai desain Figma
    const startAngle = -pi * 0.75;
    final sweepAngle = isValid ? pi * 1.3 : pi * 0.8;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.isValid != isValid || oldDelegate.value != value;
  }
}
