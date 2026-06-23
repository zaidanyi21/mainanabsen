@echo off
echo ========================================================
echo  Aplikasi Absensi Karyawan Kontrak
echo ========================================================

:: Set port
set PORT=8080

:: Dapatkan IP lokal secara otomatis
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4"') do (
    set LOCAL_IP=%%a
)
set LOCAL_IP=%LOCAL_IP: =%

echo.
echo Server berjalan di:
echo   - Lokal      : http://localhost:%PORT%
echo   - Jaringan   : http://%LOCAL_IP%:%PORT%
echo.
echo Bagikan alamat Jaringan ke perangkat lain di WiFi yang sama.
echo Tekan CTRL+C untuk berhenti.
echo ========================================================
echo.

:: --host 0.0.0.0 agar bisa diakses dari perangkat lain di jaringan
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port %PORT%

pause
