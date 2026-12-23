@echo off
rem Taruh file ini satu folder dengan all.py (dan logo.ico kalau ada)
cd /d "%~dp0"

rem Lingkungan bersih, supaya library lain di PC tidak ikut terbungkus
if exist buildenv rmdir /s /q buildenv
python -m venv buildenv
if errorlevel 1 goto gagal
set PY=buildenv\Scripts\python.exe

%PY% -m pip install --upgrade pip pyinstaller UnityPy tkinterdnd2 numpy pillow moderngl
if errorlevel 1 goto gagal

set ICON=
if exist logo.ico set ICON=--icon logo.ico --add-data "logo.ico;."

%PY% -m PyInstaller --noconfirm --clean --onefile --windowed --name AssetRepacker %ICON% ^
  --collect-all UnityPy ^
  --collect-all tkinterdnd2 ^
  --collect-all archspec ^
  --collect-all fmod_toolkit ^
  --collect-all astc_encoder ^
  --hidden-import glcontext ^
  --exclude-module scipy ^
  --exclude-module matplotlib ^
  --exclude-module pandas ^
  --exclude-module torch ^
  all.py
if errorlevel 1 goto gagal

echo.
echo Selesai. Hasilnya: dist\AssetRepacker.exe
pause
exit /b 0

:gagal
echo.
echo Build gagal. Cek pesan error di atas.
pause
exit /b 1
