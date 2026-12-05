@echo off
REM Day quà Noel (va moi thay doi trong thu muc nay) len GitHub.
REM Cach dung: bam dup vao file nay sau khi bam "Tao link & ma QR" tren trang.
setlocal
chcp 65001 >nul
cd /d "%~dp0"
title Day qua Noel len GitHub

echo.
echo  ===== DAY QUA NOEL LEN GITHUB =====
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo  [LOI] May chua cai Git. Hay cai Git for Windows roi thu lai.
  goto :end
)
if not exist ".git" (
  echo  [LOI] Thu muc nay chua ket noi voi GitHub ^(khong thay thu muc .git^).
  goto :end
)

for /f %%c in ('git status --porcelain ^| find /c /v ""') do set CHANGED=%%c
if "%CHANGED%"=="0" (
  echo  Khong co gi moi de day len. Neu vua bam Gui tren trang ma van thay
  echo  dong nay, hay kiem tra ban da chon dung thu muc Noel chua.
  echo.
  git push 2>&1
  goto :end
)

echo  Cac thay doi se duoc day len:
git status --short
echo.

git add -A
git commit -q -m "Cap nhat qua Noel %date% %time:~0,5%"
if errorlevel 1 (
  echo.
  echo  [LOI] Khong tao duoc ban luu. Xem thong bao o tren.
  goto :end
)

echo  Dang day len GitHub...
git push 2>&1
if errorlevel 1 (
  echo.
  echo  [LOI] Day len that bai. Kiem tra mang, hoac dang nhap GitHub neu duoc hoi.
  goto :end
)

echo.
echo  ===== XONG! =====
echo  Doi khoang 1 phut, GitHub se dang xong roi ban gui link / ma QR cho nguoi nhan.

:end
echo.
if /i not "%~1"=="nopause" pause
endlocal
