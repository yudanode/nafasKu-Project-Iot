import 'package:material_ui/material_ui.dart';

/// Banner peringatan gerakan terdeteksi (F2).
class GerakanBanner extends StatelessWidget {
  const GerakanBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFDE68A),
          width: 1,
        ),
      ),
      child: const Text(
        'Gerakan terdeteksi. Diam sejenak agar pembacaan akurat.',
        style: TextStyle(
          color: Color(0xFFB45309),
          fontSize: 13,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
      ),
    );
  }
}
