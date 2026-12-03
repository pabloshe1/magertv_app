# TTD — Desain Teknis MagerTV
Tagline: "Nonton dari kasur, catat dari sini"

## 1. Stack
get · dio · firebase_core / firebase_auth / cloud_firestore · shimmer ·
shared_preferences · hive_ce + hive_ce_flutter (bonus) · flutter_launcher_icons (dev)

## 2. Struktur lib/ (pola GetX MVVM bootcamp)
lib/app/
  core/        theme/, values/, utils/, widgets/
  data/
    models/    show_model.dart, watchlist_item_model.dart
    remote/    dio_client.dart, show_remote_data_source.dart
    repository/ show_repository.dart
    services/  auth_service.dart, watchlist_service.dart, theme_service.dart
  modules/     login/, register/, home/, detail/, saved/
               (masing2: bindings/, controllers/, views/)
  routes/      app_routes.dart, app_pages.dart, auth_middleware.dart
main.dart -> GetMaterialApp(initialRoute, getPages, theme, darkTheme)

## 3. Kontrak API TVMaze (base: https://api.tvmaze.com) — diverifikasi 3 Des 2026
| Endpoint | Fungsi | Bentuk respons |
|---|---|---|
| GET /shows?page=0 | list awal | array Show (maks 250/page) |
| GET /search/shows?q=x | pencarian | array {score, show} -> unwrap field .show |
| GET /shows/{id} | detail | objek Show |

Field Show -> Model (SEMUA null-safe):
  id:int · name:String · genres:List<String> (bisa [] kosong)
  image?.medium -> fallback placeholder (image BISA null)
  rating?.average -> fallback 0.0 (TERBUKTI null di data nyata)
  summary -> strip HTML: RegExp(r'<[^>]*>') lalu trim; fallback '-'
  status, language, premiered -> opsional
Rate limit: >=20 call/10s per IP; saat HTTP 429 -> jeda beberapa detik lalu retry.
Debounce search 500ms; set User-Agent "MagerTV/1.0 (capstone)" di DioClient.

## 4. Routes & Middleware
| Route | Binding | Middleware |
|---|---|---|
| /login, /register | Login/RegisterBinding | - |
| /home | HomeBinding | - |
| /detail | DetailBinding | - (aksi simpan dicek login) |
| /saved | SavedBinding | AuthMiddleware |
AuthMiddleware.redirectWhenNotMatched -> simpan route tujuan -> /login;
login sukses -> Get.offNamed(route tujuan). InitialRoute: currentUser != null ? /home : /login.

## 5. Firestore
users/{uid}/watchlist/{showId}:
  showId, title, imageUrl, genres,
  myRating (int 1-5, wajib),
  note (string, opsional),
  createdAt (serverTimestamp)
Doc ID = showId -> otomatis anti-duplikat.
Rules: match /users/{uid}/watchlist/{doc} {
  allow read, write: if request.auth != null && request.auth.uid == uid; }
Read: .snapshots() -> bindStream ke RxList. Delete: doc.delete().
Create/Update: doc.set() dengan merge: true (untuk edit rating/catatan).

## 6. State (tanpa setState utk bisnis)
HomeController: RxList<ShowModel>, RxBool isLoading, RxString error/query,
  fetch() try-catch DioException -> state error + retry; search debounce.
DetailController: terima Get.arguments; RxInt myRating (default 0), TextEditingController note;
  simpan via WatchlistService (validasi rating 1-5).
SavedController: stream per-uid; logout via AuthService; inline edit rating/catatan.

## 7. Lingkungan (warisan fix Sesi 12 — JANGAN ulangi errornya)
JDK 17 sudah diset global via flutter config. Begitu firebase_auth masuk:
1) settings.gradle.kts: kotlin.android -> 2.3.0
2) app/build.gradle.kts: hapus kotlinOptions, ganti kotlin { compilerOptions { jvmTarget JVM_17 } }

## 8. Rencana Branch (dipadatkan, mulai 3 Des)
| Tanggal | Branch | Target |
|---|---|---|
| 3 Des | docs/wireframe, feat/setup-struktur, feat/auth | docs + wireframe + setup + login/register jalan |
| 4 Des | feat/home-api | model, dio, repository, home + search + 3 state |
| 5 Des | feat/detail-firestore (+ feat/bonus-opsional) | detail, middleware, saved CRUD + rating, logout |
| 6 Des | chore/release-apk -> merge main | ikon, label, INTERNET, split-per-abi, uji HP, README, submit <= 23:59 |

## 9. Format Tampilan Rating (dikunci 3 Des)
Baris rating di halaman Detail & Saved:
"Rating komunitas: 8.5 · Rating saya: ⭐⭐⭐⭐"
- rating.average null  -> "Rating komunitas: -"
- belum memberi rating -> "Rating saya: belum dinilai"
- bintang = myRating (1-5); tap bintang di Saved = edit langsung (set merge:true).
