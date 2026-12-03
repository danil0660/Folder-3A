@echo off
setlocal
title MAGIC CORE / 3A DESKTOP BREAKER
color 0B

:: ==========================================
:: 1. AUTO ELEVATE (Paksa Admin)
:: ==========================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] BUTUH ADMIN. RELAUNCHING...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

cls
echo ======================================================
echo   MAGIC CORE / 3A DESKTOP BREAKER
echo ======================================================
echo.

:: ==========================================
:: 2. BUNUH PROSES PENJAGA (WATCHDOG)
:: ==========================================
echo [1/4] Membunuh Watchdog & Taskbar Hider...
:: secure.exetest dan Danger.exe adalah nama proses penjaga di Magic Core
taskkill /f /im secure.exetest >nul 2>&1
taskkill /f /im Danger.exe >nul 2>&1
taskkill /f /im TaskBarHider.exe >nul 2>&1
taskkill /f /im CloudGamingDesktop.exe >nul 2>&1
taskkill /f /im Launcher.exe >nul 2>&1
echo    [OK] Watchdog dibantai.

:: ==========================================
:: 3. HAPUS BLOKIR IFEO & POLICY
:: ==========================================
echo [2/4] Membersihkan blokir IFEO & Policy...
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\explorer.exe" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f >nul 2>&1
reg delete "HKLM\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /f >nul 2>&1
echo    [OK] Blokir dibersihkan.

:: ==========================================
:: 4. PAKSA SHELL KE EXPLORER
:: ==========================================
echo [3/4] Memaksa Winlogon Shell ke Explorer...
:: Ini trik paling penting biar pas explorer jalan, ga balik ke launcher mereka
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v Shell /t REG_SZ /d "explorer.exe" /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v Shell /t REG_SZ /d "explorer.exe" /f >nul 2>&1
echo    [OK] Shell dikunci ke Windows asli.

:: ==========================================
:: 5. RESTART EXPLORER (TANPA BUNUH STREAM)
:: ==========================================
echo [4/4] Merestart Explorer...
:: Cuma bunuh explorer, GameViewer/Streamer tetep aman
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul
start explorer.exe
echo    [OK] Explorer dijalankan ulang.

echo.
echo ======================================================
echo   [X] SELESAI! DESKTOP HARUSNYA TERBUKA. [X]
echo ======================================================
echo.
echo  CATATAN:
echo  - Streamer (GameViewer) TIDAK disentuh, koneksi aman.
echo  - Kalau layar jadi hitam (black screen) tapi suara masih
echo    ada, berarti ada Kernel Driver mereka yang ngeblokir.
echo    Lo harus minta admin restart dari pusat.
echo.
pause