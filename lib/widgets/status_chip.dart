import 'package:material_ui/material_ui.dart';
import '../core/theme/app_theme.dart';

/// Chip status indikator dengan titik warna dan label text.
/// Digunakan di layar Pantau, Grafik, dll.
class StatusChip extends StatelessWidget {
  final String label;
  final Color dotColor;
  final Color backgroundColor;
  final Color textColor;

  const StatusChip({
    super.key,
    required this.label,
    required this.dotColor,
    required this.backgroundColor,
    required this.textColor,
  });

  /// Chip status "Normal" (hijau).
  factory StatusChip.normal({String label = 'Normal'}) {
    return StatusChip(
      label: label,
      dotColor: AppColors.statusNormal,
      backgroundColor: const Color(0xFFECFDF5),
      textColor: AppColors.statusNormal,
    );
  }

  /// Chip status "Lambat" / "Cepat" (kuning/amber).
  factory StatusChip.peringatan({required String label}) {
    return StatusChip(
      label: label,
      dotColor: AppColors.statusLambatCepat,
      backgroundColor: const Color(0xFFFEF3C7),
      textColor: AppColors.statusLambatCepat,
    );
  }

  /// Chip status "Tidak valid" (abu-abu).
  factory StatusChip.tidakValid({String label = 'Tidak valid'}) {
    return StatusChip(
      label: label,
      dotColor: AppColors.statusInvalid,
      backgroundColor: const Color(0xFFF3F4F6),
      textColor: AppColors.statusInvalid,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
