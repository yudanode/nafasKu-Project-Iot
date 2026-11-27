import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/providers/sensor_provider.dart';
import '../widgets/gelombang_napas_card.dart';
import '../widgets/gerakan_banner.dart';
import '../widgets/laju_napas_card.dart';
import '../widgets/pantau_header.dart';
import '../widgets/pantau_metrics_row.dart';
import '../widgets/session_button.dart';

/// Layar Pantau utama (F1, F2).
class PantauScreen extends ConsumerWidget {
  const PantauScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveDataAsync = ref.watch(liveBreathDataProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: liveDataAsync.when(
          data: (data) {
            final showBanner = !data.valid || data.gerakan.toLowerCase() == 'bergerak';

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Header (Salam + Chip Status Perangkat)
                  PantauHeader(
                    baterai: data.baterai,
                    isConnected: true,
                  ),
                  const SizedBox(height: 16),

                  // 2. Banner Gerakan Terdeteksi (jika valid=false atau gerakan=bergerak)
                  if (showBanner) ...[
                    const GerakanBanner(),
                    const SizedBox(height: 16),
                  ],

                  // 3. Kartu Laju Napas Saat Ini
                  LajuNapasCard(
                    lajuNapas: data.lajuNapasan,
                    valid: data.valid,
                    kategori: data.kategori,
                  ),
                  const SizedBox(height: 16),

                  // 4. Kartu Gelombang Napas
                  GelombangNapasCard(
                    gelombang: data.gelombang,
                    valid: data.valid,
                  ),
                  const SizedBox(height: 16),

                  // 5. Kartu Metrik Kecil (Kualitas sinyal, Gerakan, Keteraturan)
                  PantauMetricsRow(
                    valid: data.valid,
                    gerakan: data.gerakan,
                    keteraturan: data.keteraturan,
                  ),
                  const SizedBox(height: 20),

                  // 6. Tombol Sesi (Mulai / Hentikan)
                  const SessionButton(),
                  const SizedBox(height: 16),

                  // 7. Footer teks wajib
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
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stack) => Center(
            child: Text(
              'Gagal memuat data: $error',
              style: const TextStyle(color: AppColors.statusPeringatan),
            ),
          ),
        ),
      ),
    );
  }
}
