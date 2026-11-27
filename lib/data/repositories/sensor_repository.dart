import '../../core/models/live_breath_data.dart';
import '../../core/models/session.dart';

/// Antarmuka sumber data sensor.
/// Implementasi: MockSensorRepository (default) dan FirebaseSensorRepository.
abstract class SensorRepository {
  /// Stream data langsung (tiap 1 detik dari mock, atau realtime dari Firebase).
  Stream<LiveBreathData> watchLiveData();

  /// Ambil daftar sesi penyimpanan.
  Future<List<Session>> getSessions();

  /// Simpan sesi baru.
  Future<void> saveSession(Session session);

  /// Hapus semua sesi.
  Future<void> clearSessions();
}
