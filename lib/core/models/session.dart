/// Model sesi pengukuran sesuai PRD bagian 5.
/// Path Firebase: /sessions/{sessionId}
class SessionPoint {
  final int waktu;
  final int? lajuNapasan;
  final bool valid;

  SessionPoint({
    required this.waktu,
    required this.lajuNapasan,
    required this.valid,
  });

  factory SessionPoint.fromJson(Map<String, dynamic> json) {
    return SessionPoint(
      waktu: json['waktu'] as int,
      lajuNapasan: json['laju_napas'] as int?,
      valid: json['valid'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'waktu': waktu,
      'laju_napas': lajuNapasan,
      'valid': valid,
    };
  }
}

class Session {
  final String id;
  final int mulai;
  final int? selesai;
  final int durasiDetik;
  final double rataRata;
  final int minimum;
  final int maksimum;
  final int persenValid;
  final List<SessionPoint> titik;

  Session({
    required this.id,
    required this.mulai,
    this.selesai,
    required this.durasiDetik,
    required this.rataRata,
    required this.minimum,
    required this.maksimum,
    required this.persenValid,
    required this.titik,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'] as String? ?? '',
      mulai: json['mulai'] as int,
      selesai: json['selesai'] as int?,
      durasiDetik: json['durasi_detik'] as int? ?? 0,
      rataRata: (json['rata_rata'] as num?)?.toDouble() ?? 0.0,
      minimum: json['minimum'] as int? ?? 0,
      maksimum: json['maksimum'] as int? ?? 0,
      persenValid: json['persen_valid'] as int? ?? 0,
      titik: (json['titik'] as List<dynamic>?)
              ?.map((e) => SessionPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mulai': mulai,
      'selesai': selesai,
      'durasi_detik': durasiDetik,
      'rata_rata': rataRata,
      'minimum': minimum,
      'maksimum': maksimum,
      'persen_valid': persenValid,
      'titik': titik.map((e) => e.toJson()).toList(),
    };
  }
}
