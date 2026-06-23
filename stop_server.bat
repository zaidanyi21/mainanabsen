@echo off
echo ========================================================
echo  Menghentikan Server Absensi (Port 8080)...
echo ========================================================
echo.

:: Mencari Process ID (PID) yang menggunakan port 8080
set PID=
for /f "tokens=5" %%a in ('netstat -ano ^| findstr LISTENING ^| findstr :8080') do set PID=%%a

if "%PID%"=="" (
    echo [INFO] Server Absensi tidak sedang berjalan atau Port 8080 sudah kosong.
) else (
    echo Ditemukan server berjalan dengan PID: %PID%
    echo Mematikan proses...
    taskkill /F /PID %PID% >nul 2>&1
    echo [OK] Server Absensi berhasil dihentikan.
)

echo.
pause
