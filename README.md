# Absensi Karyawan Kontrak

Aplikasi absensi karyawan kontrak berbasis Python menggunakan FastAPI, SQLAlchemy, SQLite, Jinja2, HTMX, dan TailwindCSS.

## Fitur Utama
- **Admin**: Dashboard, Kelola Karyawan, Departemen, Pengaturan Lokasi Kantor, Laporan Kehadiran.
- **Karyawan**: Check In & Check Out (Verifikasi Wajah & GPS), Riwayat Absensi, Profil.
- **Teknologi**: FastAPI, SQLite, HTMX, TailwindCSS, face-recognition.

## Persyaratan Sistem
- Python 3.10+
- `cmake` dan compiler C++ (untuk instalasi `dlib` / `face-recognition`)

## Cara Menjalankan (Lokal)
1. Buat virtual environment: `python -m venv venv`
2. Aktifkan venv: `venv\Scripts\activate` (Windows) atau `source venv/bin/activate` (Linux/Mac)
3. Install dependencies: `pip install -r requirements.txt`
4. Copy `.env.example` ke `.env` dan atur `SECRET_KEY`.
5. Jalankan aplikasi: `uvicorn app.main:app --reload`
6. Akses di browser: `http://localhost:8000`

## Deployment (VPS Ubuntu)
Gunakan file `docker-compose.yml` atau setup systemd service yang tersedia di folder `deployment/`.
PWA (Progressive Web App) dan akses Kamera/GPS memerlukan protokol HTTPS (SSL).
