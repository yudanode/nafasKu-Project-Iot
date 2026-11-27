/// Data langsung dari perangkat sensor sesuai PRD bagian 5.
/// Path Firebase: /devices/{deviceId}/live
class LiveBreathData {
  final int waktu; // epoch milidetik
  final int? lajuNapasan; // integer, null kalau valid=false
  final bool valid;
  final String kategori; // 'lambat' | 'normal' | 'cepat'
  final String gerakan; // 'diam' | 'bergerak'
  final String keteraturan; // 'teratur' | 'tidak_teratur'
  final int baterai; // 0-100
  final List<double> gelombang; // array float untuk grafik

  LiveBreathData({
    required this.waktu,
    required this.lajuNapasan,
    required this.valid,
    required this.kategori,
    required this.gerakan,
    required this.keteraturan,
    required this.baterai,
    required this.gelombang,
  });

  factory LiveBreathData.fromJson(Map<String, dynamic> json) {
    return LiveBreathData(
      waktu: json['waktu'] as int,
      lajuNapasan: json['laju_napas'] as int?,
      valid: json['valid'] as bool? ?? false,
      kategori: json['kategori'] as String? ?? 'normal',
      gerakan: json['gerakan'] as String? ?? 'diam',
      keteraturan: json['keteraturan'] as String? ?? 'teratur',
      baterai: json['baterai'] as int? ?? 100,
      gelombang: (json['gelombang'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'waktu': waktu,
      'laju_napas': lajuNapasan,
      'valid': valid,
      'kategori': kategori,
      'gerakan': gerakan,
      'keteraturan': keteraturan,
      'baterai': baterai,
      'gelombang': gelombang,
    };
  }
}
