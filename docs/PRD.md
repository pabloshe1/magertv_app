# PRD — MagerTV
Versi 1.1 · Acuan: rubrik capstone SanberCode (100 wajib + 15 bonus)
Tagline: "Nonton dari kasur, catat dari sini"

## 1. Persona
Penonton serial yang mau menemukan tontonan, menyimpan daftar incaran,
memberi rating & catatan pribadi, dan melanjutkannya kapan saja.

## 2. Alur Layar
Login <-> Register -> Home -> Detail -> [belum login? middleware -> Login -> kembali] -> Saved -> Logout

## 3. Kebutuhan Fungsional (wajib)
| ID | Fitur | Kriteria terima | Poin |
|---|---|---|---|
| FR-00 | Wireframe | sketsa 5 layar + panah alur di docs/wireframe/, UI konsisten dgn sketsa | 10 |
| FR-01 | Login & Register | validasi real-time (email valid, password >= 6, konfirmasi cocok); Firebase Auth asli via AuthService; loading; snackbar error Bahasa Indonesia | 15 |
| FR-02 | Home | data TVMaze via DioClient -> RemoteDataSource -> Repository; Obx: loading shimmer, error + tombol Coba Lagi, empty ramah, list kartu (thumbnail, judul, genre, rating); search menyaring; AppBar menuju Saved | 20 |
| FR-03 | Detail | Get.toNamed(Routes.DETAIL, arguments: show); gambar besar, genre, sinopsis bersih; tombol "Simpan" (rating + catatan) | 15 |
| FR-04 | Saved | stream Firestore per-uid; Create dari Detail (item + rating pribadi 1-5 + catatan), Read real-time, Delete; tampil email user; Logout | 15 |
| FR-05 | Rilis | android:label "MagerTV", ikon custom (flutter_launcher_icons), izin INTERNET, flutter build apk --split-per-abi jalan di HP fisik | 10 |
| FR-06 | Arsitektur | folder core/data/modules/routes; GetxController + Obx; tanpa setState utk logika bisnis | 15 |

## 4. Bonus (opsional, +5 per fitur, kerjakan jika wajib 100%)
- B-A Filter genre: chip di Home (Semua, Drama, Comedy, ...) tersinkron dengan search.
- B-B Offline Hive CE: cache list/favorit + TypeAdapter, tetap tampil saat mode pesawat.
- B-C Dark/Light: Get.changeThemeMode + persist SharedPreferences, bertahan setelah force close.

## 5. Non-Fungsional
UI Bahasa Indonesia · parsing null-safe · tanpa API key · debounce search 500ms ·
kredit "Data dari TVmaze" (lisensi CC BY-SA) tampil di halaman Saved/About.

## 6. Checklist Terima (uji pada APK RILIS di HP fisik)
1. Ikon + nama MagerTV muncul di home screen.
2. Email asal / password 3 huruf ditolak validasi.
3. Daftar akun baru asli -> berhasil masuk.
4. List API tampil; search menyaring; matikan internet -> error + Coba Lagi.
5. Logout -> buka Saved / tekan Simpan -> dicegat ke Login -> setelah login kembali ke tujuan.
6. Simpan dengan rating (1-5) + catatan dari Detail -> tutup & buka lagi -> masih ada, hanya milik akun itu; hapus -> hilang; ubah rating/catatan -> update tersimpan.
7. Bonus: filter akurat; tema bertahan setelah force close; cache tampil saat mode pesawat.

## 7. Out of Scope
Streaming/pemutar video (ilegal & di luar rubrik). MagerTV = katalog metadata + catatan pribadi.
