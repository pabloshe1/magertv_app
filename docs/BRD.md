# BRD — MagerTV (Watchlist Serial TV)
Versi 1.0 · 3 Des 2026 · Pemilik: Pablo (individu)

## 1. Latar Belakang
Penonton serial sering lupa judul tontonan, progres, dan catatan pribadinya
karena tersebar di chat dan notes. MagerTV — "Nonton dari kasur, catat dari sini" — menyatukan katalog serial
(sumber: TVMaze API) dengan watchlist + catatan pribadi per akun (Firestore).

## 2. Tujuan
- Portofolio capstone SanberCode: membuktikan GetX MVVM, REST via Dio,
  Firebase Auth + Firestore, dan rilis APK bertanda tangan.
- Target nilai: 100 poin wajib + 15 bonus.
- Bukan produk komersial, tanpa monetisasi.

## 3. Stakeholder
| Peran | Kepentingan |
|---|---|
| Pengguna (penonton serial) | cari serial, simpan watchlist + catatan |
| Evaluator SanberCode | verifikasi 7 komponen rubrik + histori Git |

## 4. Ruang Lingkup
IN  : Login, Register, Home (list + search), Detail, Saved (CRUD + rating pribadi + catatan + logout);
      bonus: filter genre, cache Hive CE, dark/light mode.
OUT : streaming/download video, fitur sosial/chat, pembayaran, rilis iOS.

## 5. Metrik Sukses
- 7 komponen wajib lolos checklist uji (lihat PRD bagian 6).
- APK app-arm64-v8a-release.apk terpasang & jalan di HP fisik.
- Repo publik: main berisi kode final, branch fitur terlihat, commit bertahap.

## 6. Kendala
Deadline 6 Des 2026 23:59 WIB · kerja 100% individu · API publik tanpa key ·
Firebase paket Spark (gratis) · mulai pengerjaan 3 Des (jadwal dipadatkan).

## 7. Risiko & Mitigasi
| Risiko | Mitigasi |
|---|---|
| Rate limit TVMaze (20 req/10s, HTTP 429) | debounce search 500ms, backoff saat 429 |
| JSON null (image, rating) & summary HTML | model null-safe + fallback + strip tag HTML |
| Waktu mepet | kerjakan wajib dulu, bonus hanya jika wajib 100% |
| Kotlin/JDK mismatch saat tambah Firebase | pakai fix Sesi 12: JDK 17 global, Kotlin 2.3.0, compilerOptions DSL |
| Lisensi CC BY-SA TVMaze | wajib kredit "Data dari TVmaze" + link di aplikasi |
