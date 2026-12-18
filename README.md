# Dart Viewer Flutter Backend (Railway)

Backend untuk Dart Viewer. Backend ini menyediakan:
- `POST /api/upload` — menerima ZIP project Flutter.
- `GET /api/:id/files` dan `GET /api/:id/file` — daftar dan isi file Dart.
- `POST /api/:id/analyze` — menjalankan `flutter pub get` dan `flutter analyze`.
- `POST /api/:id/preview` — menjalankan `flutter build web`.
- `/preview/:id/...` — menyajikan hasil Flutter Web.
- `GET /health` — health check Railway.

## Deploy ke Railway

1. Upload isi folder ZIP ini ke repository GitHub baru (misalnya `dart-viewer-railway`).
2. Di Railway pilih **New Project → Deploy from GitHub Repo**.
3. Pilih repository tersebut. Railway akan mendeteksi `Dockerfile` dan membangun image.
4. Setelah deploy selesai, buka **Settings → Networking → Generate Domain**.
5. Salin domain HTTPS yang dibuat Railway, misalnya `https://nama-service.up.railway.app`.
6. Kirim domain itu kembali agar ZIP Vercel dapat diisi dengan alamat backend yang tepat.

## Catatan

- Jangan menambahkan `https://` dua kali. Gunakan domain HTTPS Railway lengkap sebagai nilai `BACKEND_URL` pada Vercel.
- Backend memerlukan resource memori/CPU yang cukup untuk Flutter SDK dan proses build Flutter Web. Paket Flutter SDK membuat image Docker cukup besar; build pertama dapat memakan waktu.
- Penyimpanan project saat ini bersifat sementara dan berada di filesystem container. Jangan restart/redeploy Railway ketika sedang memakai project yang sudah di-upload.
- Batas upload ZIP di backend adalah 100 MB.
