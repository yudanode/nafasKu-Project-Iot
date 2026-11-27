# PRD: NafasKu (Aplikasi Pemantau Laju Napas)

Dokumen ini ditulis untuk manusia dan AI coding assistant. Baca seluruhnya sebelum mengubah kode.

## 1. Ringkasan

NafasKu adalah aplikasi mobile (Flutter) yang menampilkan **laju napas (napas per menit)** dari perangkat sensor yang dipakai di dada. Perangkat terdiri dari **ESP32 (DOIT ESP32 DevKit V1)** dan **satu sensor gerak MPU6050**. Proyek ini adalah **prototipe pemantauan untuk tugas akhir**, bukan alat medis.

Status kode saat ini: proyek Flutter baru (`nafas_ku`), `lib/main.dart` masih template counter bawaan dan harus diganti.

Status Firebase: **dipilih sebagai penghubung, tetapi belum dibuat.** Persiapkan kodenya sekarang, aplikasi tetap berjalan dengan data simulasi (lihat bagian 8).

Status desain: tiga layar sudah didesain di Figma (Pantau, Pantau saat gerakan terdeteksi, Grafik napas). Layar lain belum (lihat bagian 6.1).

## 2. Tujuan dan non-tujuan

**Tujuan**
- Menampilkan laju napas waktu nyata, status kualitas sinyal, dan grafik gelombang napas.
- Menyimpan riwayat sesi pengukuran dan menampilkannya.
- Mengatur batas peringatan dan mengirim notifikasi saat di luar batas.
- Menampilkan status perangkat (koneksi, baterai).

**Non-tujuan (jangan dibuat)**
- Tidak mengukur SpO2, detak jantung, atau suhu tubuh.
- Tidak mendukung pengukuran saat joging atau aktivitas berat.
- Tidak memberi diagnosis atau saran medis.
- Aplikasi tidak menghitung napas dari data mentah sensor. Itu tugas ESP32.

## 3. Pengguna dan konteks pemakaian

- Pengguna: pengembang/peneliti dan peserta uji.
- Kondisi pengukuran: duduk, berdiri, berbaring, gerakan ringan.
- Saat ada gerakan besar, perangkat menandai data **tidak valid**. Aplikasi harus menampilkannya apa adanya, bukan menyembunyikannya.

## 4. Arsitektur

```
MPU6050 -> ESP32 (filter, deteksi gerakan, hitung napas) -> Firebase -> Aplikasi Flutter
```

- **ESP32:** seluruh pengolahan sinyal. Mengirim hasil (bukan data mentah).
- **Aplikasi:** tampilan, riwayat sesi, pengaturan, notifikasi.
- **Keputusan:** Firebase Realtime Database dipakai sebagai penghubung ESP32 dan aplikasi. **Status: belum dibuat.** Project Firebase belum ada dan belum ada file konfigurasinya. Siapkan kode dan strukturnya sekarang, tetapi aplikasi harus tetap berjalan dengan mock sampai Firebase jadi. Lapisan data memakai antarmuka (lihat bagian 8) sehingga pindah dari mock ke Firebase cukup mengganti satu implementasi.

## 5. Kontrak data

Nama field memakai bahasa Indonesia, huruf kecil dengan garis bawah.

**Data langsung** di `/devices/{deviceId}/live`
```json
{
  "waktu": 1764000000000,
  "laju_napas": 16,
  "valid": true,
  "kategori": "normal",
  "gerakan": "diam",
  "keteraturan": "teratur",
  "baterai": 82,
  "gelombang": [0.01, 0.03, 0.05]
}
```
- `waktu`: epoch milidetik.
- `laju_napas`: integer, atau `null` kalau `valid` bernilai `false`.
- `kategori`: `lambat` | `normal` | `cepat`. Acuan awal: di bawah 12 lambat, 12-20 normal, di atas 20 cepat. Batas bisa diubah pengguna.
- `gerakan`: `diam` | `bergerak`.
- `keteraturan`: `teratur` | `tidak_teratur`.
- `baterai`: persen 0-100.
- `gelombang`: array float hasil filter untuk grafik (usulan: sekitar 50 titik, 10 Hz, diperbarui tiap beberapa detik).

**Sesi** di `/sessions/{sessionId}`
```json
{
  "mulai": 1764000000000,
  "selesai": 1764000600000,
  "durasi_detik": 600,
  "rata_rata": 16.2,
  "minimum": 12,
  "maksimum": 19,
  "persen_valid": 91,
  "titik": [{ "waktu": 1764000005000, "laju_napas": 16, "valid": true }]
}
```

## 6. Fitur dan layar

Bottom navigation, 4 tab: **Pantau, Riwayat, Perangkat, Pengaturan**.

| ID | Layar | Kebutuhan | Kriteria selesai |
|---|---|---|---|
| F1 | Pantau | Angka laju napas besar, chip status (Normal/Lambat/Cepat), cincin warna, grafik gelombang, kartu Kualitas sinyal, Gerakan, Keteraturan, tombol Mulai/Hentikan sesi dengan timer | Data live tampil dan berubah tanpa restart |
| F2 | Pantau (gerakan) | Saat `valid=false`: angka diganti `--` abu-abu, grafik abu-abu, banner "Gerakan terdeteksi. Diam sejenak agar pembacaan akurat." | Tampilan berganti otomatis mengikuti data |
| F3 | Grafik napas | Grafik besar, chip rentang 30 dtk / 1 mnt / 5 mnt, kartu Terendah/Tertinggi/Rata-rata | Rentang waktu bisa diganti |
| F4 | Riwayat | Chip Hari ini / 7 hari / 30 hari, grafik batang rata-rata harian, daftar sesi | Daftar sesi tersimpan dan bisa dibuka |
| F5 | Detail sesi | Kartu Rata-rata, Terendah, Tertinggi, Waktu valid, grafik sesi, linimasa status, tombol Ekspor CSV | File CSV bisa dibagikan |
| F6 | Perangkat | Kartu perangkat (status, sinyal, baterai, firmware), tombol Hubungkan ulang dan Kalibrasi, panduan pemasangan sensor | Status koneksi akurat |
| F7 | Perangkat (kosong) | Keadaan belum terhubung dengan tombol "Hubungkan perangkat" | Muncul bila tidak ada data live |
| F8 | Pengaturan | Toggle Notifikasi, toggle peringatan sinyal tidak valid, slider batas bawah (default 12) dan batas atas (default 20), Ekspor data, bagian "Tentang & batasan" | Pengaturan tersimpan setelah aplikasi ditutup |
| F9 | Peringatan | Bottom sheet "Laju napas di luar batas" dengan tombol Lihat dan Abaikan | Muncul saat nilai melewati batas |

### 6.1 Status desain (Figma: "Design NafasKu monitor")

**Sudah didesain:** F1 Pantau, F2 Pantau (gerakan terdeteksi), F3 Grafik napas. Ikuti desain ini sedekat mungkin.
**Belum didesain:** F4 sampai F9 dan mode gelap. Kerjakan sesuai deskripsi di tabel dengan **gaya dan komponen yang sama** seperti tiga layar yang sudah ada (warna, jarak, kartu, chip). Jangan menunggu desain. Beri komentar `// TODO: sesuaikan dengan desain Figma` pada layar tersebut.

**F1 Pantau, urutan dari atas ke bawah**
1. Header: teks kecil "Halo", judul besar "NafasKu". Di kanan: chip "Terhubung" (titik hijau) dan chip baterai (ikon + "82%").
2. Kartu "Laju napas saat ini": cincin tipis teal mengelilingi angka sangat besar (contoh 16), di bawahnya "napas/menit", lalu chip status ("Normal" dengan titik hijau).
3. Kartu "Gelombang napas": indikator "Langsung" (titik hijau) di pojok kanan atas, grafik garis halus tanpa garis bantu, label sumbu bawah "15 dtk lalu" dan "Sekarang".
4. Tiga kartu kecil sejajar (ikon, label kecil, nilai): "Kualitas sinyal: Valid", "Gerakan: Diam", "Keteraturan: Teratur".
5. Tombol teal lebar penuh "Mulai sesi" dengan ikon play. Saat sesi berjalan menjadi "Hentikan sesi" dengan timer.
6. Teks kecil rata tengah: "Prototipe pemantauan, bukan alat medis."
7. Bottom navigation. Tab aktif ditandai pil mint di belakang ikon.

**F2 Pantau (gerakan terdeteksi), perbedaan dari F1**
- Banner di atas kartu utama (latar kuning pucat, tepi kuning): "Gerakan terdeteksi. Diam sejenak agar pembacaan akurat."
- Angka diganti dua garis "--" abu-abu, cincin abu-abu, chip "Tidak valid" abu-abu, grafik dan indikator "Langsung" abu-abu.
- Kartu Gerakan menampilkan "Bergerak" berwarna kuning.
- **Koreksi terhadap desain:** di Figma kartu "Kualitas sinyal" masih tertulis "Valid" pada kondisi ini. Di kode harus menampilkan **"Tidak valid"** (abu-abu) agar konsisten dengan data `valid=false`.

**F3 Grafik napas**
- Tanpa bottom navigation. Tombol kembali bulat putih di kiri dan judul besar "Grafik napas".
- Chip rentang "30 dtk" (terpilih, teal penuh), "1 mnt", "5 mnt".
- Kartu "Gelombang napas" dengan indikator "Langsung", subjudul "Sinyal sensor dada", grafik besar dengan garis bantu tipis, label waktu "-30 dtk", "-20 dtk", "-10 dtk", "Sekarang", dan judul sumbu "Waktu (detik)".
- Bagian "Ringkasan" dengan keterangan "30 detik terakhir" dan tiga kartu: Terendah, Tertinggi, Rata-rata (kartu rata-rata berlatar mint), satuan "napas/menit".
- Chip rentang mengubah rentang sumbu waktu dan keterangan ringkasan ("1 menit terakhir", "5 menit terakhir").

Angka pada desain (16, 14, 18, 82%) hanya contoh, bukan nilai tetap.

## 7. Aturan tampilan

- Seluruh teks antarmuka berbahasa **Indonesia**.
- Gaya: tenang, bersih, kartu bulat (radius 20), banyak ruang putih. Mode terang utama, mode gelap untuk Pantau dan Riwayat.
- Warna: primer teal `#0F766E`, permukaan mint `#E6F4F1`, latar `#F8FAF9`, teks `#1F2937`. Status: normal hijau `#16A34A`, lambat/cepat kuning `#D97706`, tidak valid/terputus abu `#9CA3AF`, peringatan merah `#DC2626` (hemat).
- Font: Plus Jakarta Sans. Angka utama sangat besar dan tebal. Ukuran teks minimum 14.
- Gunakan komponen Material 3 standar. Hindari efek rumit yang sulit dibuat di Flutter.
- Desain ada di Figma ("Design NafasKu monitor"). Untuk layar yang sudah didesain (F1 sampai F3) ikuti desain persis. Untuk layar lain lihat bagian 6.1. Warna dan font di atas sudah dipakai di desain.

## 8. Ketentuan teknis (Flutter)

- Target utama: **Android**. Target Windows dipakai hanya untuk uji di komputer.
- Paket yang diusulkan: `firebase_core`, `firebase_database`, `fl_chart`, `flutter_riverpod`, `shared_preferences`, `flutter_local_notifications`, `share_plus`, `path_provider`, `google_fonts`, `intl`.
- Struktur `lib/` yang diusulkan:
```
lib/
  main.dart
  app/        (tema, rute)
  core/       (model data, konstanta)
  data/       (SensorRepository: antarmuka, MockSensorRepository, FirebaseSensorRepository)
  features/   (pantau, riwayat, perangkat, pengaturan)
  widgets/    (komponen bersama: kartu metrik, chip status, kartu grafik)
```
- **Wajib ada mode data simulasi (mock).** Aplikasi harus bisa dijalankan dan diuji penuh tanpa perangkat. Mock menghasilkan laju napas acak 12-20, sesekali `valid=false` dan `gerakan=bergerak`.
- **Persiapan Firebase (status: belum dibuat).** Firebase akan dipakai, tetapi project Firebase belum ada. Siapkan struktur kode sekarang, dan aplikasi harus tetap berjalan penuh dengan mock:
  - Tambahkan `firebase_core` dan `firebase_database` ke `pubspec.yaml`.
  - Buat flag konfigurasi `useFirebase` (default `false`, misalnya lewat `--dart-define=USE_FIREBASE=true`). Provider repository memilih `MockSensorRepository` atau `FirebaseSensorRepository` berdasarkan flag ini.
  - Buat `FirebaseSensorRepository` yang mengikuti kontrak data bagian 5 (`/devices/{deviceId}/live` dan `/sessions`). Boleh masih berisi `TODO` dan belum teruji.
  - Panggil `Firebase.initializeApp()` **hanya jika** `useFirebase` bernilai true. Aplikasi tidak boleh crash karena Firebase belum dikonfigurasi.
  - **Jangan membuat `firebase_options.dart` palsu** dan jangan membuat `google-services.json` buatan. Kedua file itu dibuat pengguna nanti lewat `flutterfire configure`.
  - `deviceId` sementara: konstanta `nafasku-01` di file konfigurasi.
  - Aturan keamanan database dibahas nanti.
- Jangan menaruh kunci atau kredensial di kode yang ikut ke repositori publik.

## 9. Urutan pengerjaan

1. Tema, rute, dan bottom navigation dengan layar kosong.
2. Model data, antarmuka `SensorRepository`, dan mock.
3. Layar Pantau (F1, F2) dengan data mock.
4. Grafik napas (F3).
5. Penyimpanan sesi lokal, Riwayat, dan Detail sesi (F4, F5), termasuk ekspor CSV.
6. Pengaturan dan notifikasi (F8, F9).
7. Layar Perangkat (F6, F7).
8. Siapkan lapisan Firebase (`FirebaseSensorRepository`, flag `useFirebase`, provider). Tetap default mock.
9. Setelah pengguna membuat project Firebase: jalankan `flutterfire configure`, aktifkan flag, uji dengan data uji manual di Firebase console, lalu dari ESP32.
10. Mode gelap dan penyempurnaan.

## 10. Batasan dan teks wajib

Tampilkan di aplikasi (footer Pantau dan bagian "Tentang & batasan"):
- "Prototipe pemantauan, bukan alat medis."
- "Tidak untuk aktivitas berat seperti joging. Bukan alat medis atau alat diagnosis."

Jangan menulis teks yang mengklaim diagnosis, pengobatan, atau kondisi kesehatan tertentu.

## 11. Pertanyaan terbuka

- Aturan keamanan Firebase (rules), nama project, dan region, ditentukan saat project Firebase dibuat.
- Apakah perlu login pengguna, atau cukup satu perangkat tanpa akun?
- Berapa lama riwayat disimpan, dan di mana (lokal atau cloud)?
- Format dan frekuensi pengiriman `gelombang` dari ESP32.
