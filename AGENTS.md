# Instruksi untuk AI agent: NafasKu

Baca `docs/PRD.md` sebelum mengerjakan apa pun. Itu sumber kebenaran untuk tujuan, kontrak data, layar, dan urutan kerja.

## Aturan singkat

- Aplikasi Flutter untuk memantau laju napas. Hanya **laju napas**: bukan SpO2, detak jantung, atau suhu.
- Seluruh teks antarmuka dalam **bahasa Indonesia**.
- Prototipe pemantauan, **bukan alat medis**. Jangan menulis teks yang mengklaim diagnosis.
- Mulai dengan **data simulasi (mock)**. Jangan menunggu perangkat atau Firebase.
- Ikuti urutan pengerjaan di PRD bagian 9. Kerjakan satu langkah, pastikan aplikasi bisa dijalankan, baru lanjut.
- Pisahkan sumber data lewat `SensorRepository`. **Firebase akan dipakai tetapi belum dibuat.** Siapkan kodenya dengan flag `useFirebase` (default false). Jangan panggil `Firebase.initializeApp()` tanpa flag itu, dan jangan membuat `firebase_options.dart` atau `google-services.json` palsu.
- Jangan menaruh kunci atau kredensial di kode.
- Desain UI ada di Figma ("Design NafasKu monitor"). Layar Pantau, Pantau (gerakan terdeteksi), dan Grafik napas sudah didesain. Layar lain mengikuti PRD bagian 6.1 dengan gaya yang sama. Pada kondisi gerakan, kartu "Kualitas sinyal" harus menampilkan "Tidak valid".
- Jika ada yang ambigu atau PRD bertentangan dengan kode yang ada, tanyakan dulu, jangan menebak.

## Perintah umum

```
flutter pub get
flutter analyze
flutter run
```
