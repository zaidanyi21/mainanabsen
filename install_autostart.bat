@echo off
:: Script ini harus dijalankan sebagai Administrator
:: Klik kanan -> Run as administrator

echo ========================================================
echo  Mendaftarkan Absensi App ke Task Scheduler...
echo ========================================================
echo.

set TASK_NAME=AbsensiApp
set XML_PATH=C:\lalang\mainan program\Absensi\deployment\AbsensiAutoStart.xml

:: Hapus task lama jika ada
schtasks /delete /tn "%TASK_NAME%" /f >nul 2>&1

:: Daftarkan task dari XML
schtasks /create /tn "%TASK_NAME%" /xml "%XML_PATH%" /f

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] AbsensiApp berhasil didaftarkan ke Task Scheduler!
    echo      Aplikasi akan otomatis berjalan setiap kali Anda login ke Windows.
    echo.
    echo Untuk menghapus: jalankan uninstall_autostart.bat
) else (
    echo.
    echo [GAGAL] Gagal mendaftarkan task. Pastikan Anda menjalankan sebagai Administrator.
)

echo.
pause
