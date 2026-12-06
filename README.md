# MagerTV - Proyek Akhir Bootcamp Flutter SMK

> "Nonton dari kasur, catat dari sini"

## Identitas Peserta
- **Nama Lengkap:** Febriana Nugraha
- **Asal Sekolah / Kelas:** SMK IT Assyifa / XII RPL
- **Tema & REST API:** Opsi 2 - MagerTV / Watchlist Serial TV (TVMaze Public API)

## Tautan Penting
- **Wireframe UI/UX:** https://github.com/pabloshe1/magertv_app/tree/main/docs/wireframe
- **Unduh APK Rilis:** https://drive.google.com/file/d/1EOZMVpqbcJIzFpfrRbYrYgNL5jSLePoT/view?usp=share_link

## Fitur Wajib yang Diimplementasikan
- [x] Wireframe & Alur UI/UX (PNG monochrome Stitch + SVG panah alur)
- [x] Struktur GetX MVVM (core, data, modules, routes)
- [x] Login & Register (Validasi Form + Firebase Auth)
- [x] Home (REST API Dio, Shimmer Loading, Error Retry, Search debounce)
- [x] Detail Item + AuthMiddleware Route Guard
- [x] Catatan/Tersimpan Akun (Cloud Firestore Real-time CRUD + Logout)
- [x] Custom Nama, Launcher Icon, & Release APK (--split-per-abi)

## Fitur Bonus Opsional yang Diambil
- [x] Filter Kategori (+5) - chip genre sinkron dengan pencarian
- [x] Offline Storage / Cache Hive CE (+5) - TypeAdapter show_model.g.dart, banner cache saat offline
- [x] Dark Mode & Light Mode dengan SharedPreferences (+5) - persist setelah force close

## Akun Demo (untuk penguji)
- Email    : magertv@test.com
- Password : mager123

## Cara Menjalankan
flutter pub get
flutter run
dart run build_runner build --delete-conflicting-outputs  # jika model Hive berubah

Uji rilis: emulator Android 16 (arm64); screenshot bukti di docs/screenshots.

## Riwayat Branch (feature branching)
main · docs/wireframe · feat/setup-struktur · feat/auth · feat/home-api ·
feat/detail-firestore · feat/bonus-opsional · chore/release-apk · feat/ui-polish

## Kredit Data
Data & poster serial: TVmaze (https://www.tvmaze.com) - lisensi CC BY-SA.
