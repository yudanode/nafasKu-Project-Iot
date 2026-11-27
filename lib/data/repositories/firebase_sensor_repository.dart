import '../../core/models/live_breath_data.dart';
import '../../core/models/session.dart';
import 'sensor_repository.dart';

/// Implementasi Firebase Realtime Database.
/// PRD bagian 8: boleh berisi TODO, belum teruji.
/// Firebase.initializeApp() dipanggil di luar kelas ini, hanya jika useFirebase true.
class FirebaseSensorRepository implements SensorRepository {
  @override
  Stream<LiveBreathData> watchLiveData() {
    // TODO: implementasi Firebase Realtime Database stream dari
    // /devices/{deviceId}/live setelah project Firebase dibuat.
    throw UnimplementedError('FirebaseSensorRepository belum diimplementasikan');
  }

  @override
  Future<List<Session>> getSessions() async {
    // TODO: ambil dari /sessions
    throw UnimplementedError('FirebaseSensorRepository belum diimplementasikan');
  }

  @override
  Future<void> saveSession(Session session) async {
    // TODO: simpan ke /sessions
    throw UnimplementedError('FirebaseSensorRepository belum diimplementasikan');
  }

  @override
  Future<void> clearSessions() async {
    // TODO
    throw UnimplementedError('FirebaseSensorRepository belum diimplementasikan');
  }
}
