import 'dart:async';
import 'dart:math';

import '../../core/models/live_breath_data.dart';
import '../../core/models/session.dart';
import 'sensor_repository.dart';

/// Mock data sensor sesuai PRD bagian 8.
/// Menghasilkan laju napas acak 12-20, sesekali valid=false dan gerakan=bergerak.
class MockSensorRepository implements SensorRepository {
  final _random = Random();
  final _sessions = <Session>[];

  @override
  Stream<LiveBreathData> watchLiveData() {
    return Stream.periodic(const Duration(seconds: 1), (_) {
      final waktu = DateTime.now().millisecondsSinceEpoch;
      final gerakan = _random.nextDouble() < 0.15 ? 'bergerak' : 'diam';
      final valid = gerakan == 'diam' || _random.nextDouble() < 0.9;
      final lajuNapasan = valid ? 12 + _random.nextInt(9) : null;

      String kategori;
      if (lajuNapasan == null) {
        kategori = 'normal';
      } else if (lajuNapasan < 12) {
        kategori = 'lambat';
      } else if (lajuNapasan > 20) {
        kategori = 'cepat';
      } else {
        kategori = 'normal';
      }

      final keteraturan =
          _random.nextDouble() < 0.1 ? 'tidak_teratur' : 'teratur';
      final baterai = 80 + _random.nextInt(20);

      final gelombang = List.generate(
        50,
        (_) => _random.nextDouble() * 0.1,
      );

      return LiveBreathData(
        waktu: waktu,
        lajuNapasan: lajuNapasan,
        valid: valid,
        kategori: kategori,
        gerakan: gerakan,
        keteraturan: keteraturan,
        baterai: baterai,
        gelombang: gelombang,
      );
    });
  }

  @override
  Future<List<Session>> getSessions() async {
    return List.unmodifiable(_sessions);
  }

  @override
  Future<void> saveSession(Session session) async {
    _sessions.add(session);
  }

  @override
  Future<void> clearSessions() async {
    _sessions.clear();
  }
}
