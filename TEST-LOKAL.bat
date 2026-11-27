@echo off
setlocal
cd /d "%~dp0"
echo =============================================
echo STATUS HD PRO MOBILE - V0.5.3 BETA
echo =============================================
echo Versi ini menggunakan port baru 5187 agar tidak tertukar dengan V0.5 lama.
echo.
if not exist node_modules (
  echo Memasang komponen aplikasi. Pastikan internet aktif...
  call npm.cmd install --no-audit --no-fund
  if errorlevel 1 goto failed
)
echo Membuat build V0.5.3...
call npm.cmd run build
if errorlevel 1 goto failed
echo.
echo Membuka STATUS HD PRO V0.5.3...
start "STATUS HD PRO V0.5.3" http://127.0.0.1:5187/
echo Biarkan jendela CMD ini tetap terbuka selama aplikasi digunakan.
echo Tekan Ctrl+C di jendela ini untuk menghentikan server.
call npm.cmd run dev
if errorlevel 1 goto failed
goto end
:failed
echo.
echo GAGAL. Catat pesan error di atas dan kirim screenshot.
pause
:end
endlocal
