import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/models/live_breath_data.dart';
import '../repositories/firebase_sensor_repository.dart';
import '../repositories/mock_sensor_repository.dart';
import '../repositories/sensor_repository.dart';

/// Provider pilihan repository berdasarkan flag useFirebase.
/// Default: mock. Firebase hanya jika --dart-define=USE_FIREBASE=true.
final sensorRepositoryProvider = Provider<SensorRepository>((ref) {
  if (useFirebase) {
    return FirebaseSensorRepository();
  }
  return MockSensorRepository();
});

/// Provider stream data langsung dari repository yang aktif.
final liveBreathDataProvider = StreamProvider<LiveBreathData>((ref) {
  final repo = ref.watch(sensorRepositoryProvider);
  return repo.watchLiveData();
});

/// Provider riwayat data langsung hingga 300 data point (5 menit terakhir).
final liveBreathHistoryProvider = StreamProvider<List<LiveBreathData>>((ref) async* {
  final history = <LiveBreathData>[];
  final repo = ref.watch(sensorRepositoryProvider);

  await for (final data in repo.watchLiveData()) {
    history.add(data);
    if (history.length > 300) {
      history.removeAt(0);
    }
    yield List<LiveBreathData>.from(history);
  }
});
