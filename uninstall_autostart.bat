@echo off
:: Script ini harus dijalankan sebagai Administrator

echo ========================================================
echo  Menghapus Absensi App dari Task Scheduler...
echo ========================================================
echo.

schtasks /delete /tn "AbsensiApp" /f

if %ERRORLEVEL% EQU 0 (
    echo [OK] AbsensiApp berhasil dihapus dari Task Scheduler.
) else (
    echo [INFO] Task tidak ditemukan atau sudah dihapus.
)

echo.
pause
