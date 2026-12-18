# DartViewer — Replit Edition

Workspace ringan untuk membuka project Flutter: upload ZIP, jelajahi file `.dart`, jalankan `flutter analyze`, dan buat preview Flutter Web. UI memakai tema terang yang clean dan responsif.

## Menjalankan di Replit
1. Buat Repl baru dengan template **Node.js**.
2. Upload ZIP ini ke Replit, lalu extract seluruh isi ZIP ke root project (pastikan `server.js`, `.replit`, `replit.nix`, dan folder `public` berada di root).
3. Tekan **Run**. Script `start.sh` akan memasang Flutter SDK stable dan menyiapkan Flutter Web saat pertama kali dijalankan. Proses pertama dapat memakan waktu dan ruang penyimpanan.
4. Setelah log `DartViewer running...` muncul, buka tab Webview.

## Fitur
- Upload satu project Flutter dalam format ZIP (maksimum 100 MB).
- Ekstraksi ZIP menggunakan JavaScript, bukan perintah sistem `unzip`.
- Daftar dan pembacaan file Dart.
- `flutter pub get` + `flutter analyze`.
- `flutter build web --release` dan preview di dalam workspace.
- API health check di `/health`.

## Catatan
- Upload ZIP harus berisi `pubspec.yaml` di root, atau satu folder project yang membungkusnya.
- Preview hanya untuk project yang mendukung Flutter Web. Plugin Android/iOS/native tertentu mungkin tidak kompatibel.
- Build Flutter Web membutuhkan resource CPU, RAM, dan disk yang cukup. Batas Replit/deployment dapat berbeda menurut paket dan dapat membatasi proses build yang besar.
- Project yang diupload disimpan sementara pada disk runtime; jangan menganggapnya sebagai penyimpanan permanen. Hindari mengunggah kode atau rahasia sensitif ke Repl publik.
- Flutter SDK diunduh pertama kali saat Run; jangan hentikan proses sebelum instalasi selesai.
