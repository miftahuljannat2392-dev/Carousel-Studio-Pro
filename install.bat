@echo off
setlocal
title Carousel Studio Pro - Installer
set "SRC=%~dp0extension"
set "DEST=%APPDATA%\Adobe\CEP\extensions\CarouselStudioPro"

echo ============================================
echo   CAROUSEL STUDIO PRO - Windows installer
echo ============================================
echo.
if not exist "%SRC%\CSXS\manifest.xml" (
  echo ERROR: Cannot find extension\CSXS\manifest.xml next to this script.
  echo Extract the whole zip first, then run install.bat from the extracted folder.
  pause & exit /b 1
)
tasklist /FI "IMAGENAME eq AfterFX.exe" 2>nul | find /I "AfterFX.exe" >nul
if not errorlevel 1 (
  echo NOTE: After Effects is running. Installation will continue, but you must
  echo       restart After Effects before the panel appears.
  echo.
)

echo Installing to: %DEST%
if exist "%DEST%" rmdir /S /Q "%DEST%"
xcopy "%SRC%" "%DEST%\" /E /I /Y /Q >nul
if errorlevel 1 ( echo ERROR: Copy failed. & pause & exit /b 1 )
if not exist "%DEST%\CSXS\manifest.xml" ( echo ERROR: Copy verification failed. & pause & exit /b 1 )

echo.
echo This extension is not signed with an Adobe-trusted certificate, so After Effects
echo only loads it when "PlayerDebugMode" is enabled for your Windows user.
echo Setting HKCU\Software\Adobe\CSXS.9 to CSXS.12 PlayerDebugMode=1 (current user only, no admin needed)...
for %%V in (9 10 11 12) do reg add "HKCU\Software\Adobe\CSXS.%%V" /v PlayerDebugMode /t REG_SZ /d 1 /f >nul 2>&1

echo.
echo DONE. Next steps:
echo   1. Fully close and restart After Effects.
echo   2. Open the menu  Window ^> Extensions ^> Carousel Studio Pro
echo.
echo If the menu entry is missing, see README.md ^> Troubleshooting.
pause
