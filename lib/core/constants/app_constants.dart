/// Konfigurasi aplikasi NafasKu.
/// Firebase belum diaktifkan default. Nyalakan via --dart-define=USE_FIREBASE=true.
const bool useFirebase = bool.fromEnvironment('USE_FIREBASE', defaultValue: false);

/// ID perangkat sementara sesuai PRD bagian 8.
const String deviceId = 'nafasku-01';
