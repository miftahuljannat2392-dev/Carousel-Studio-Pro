@echo off
setlocal
title Carousel Studio Pro - Uninstaller
set "DEST=%APPDATA%\Adobe\CEP\extensions\CarouselStudioPro"
echo Removing %DEST% ...
if exist "%DEST%" ( rmdir /S /Q "%DEST%" & echo Extension folder removed. ) else ( echo Nothing to remove: extension is not installed for this user. )
echo.
echo The PlayerDebugMode registry flag (HKCU\Software\Adobe\CSXS.9-12) was set by install.bat.
echo Other unsigned extensions may rely on it, so it is left in place unless you choose to remove it.
set /p RM="Remove the PlayerDebugMode flag as well? (y/N): "
if /I "%RM%"=="y" (
  for %%V in (9 10 11 12) do reg delete "HKCU\Software\Adobe\CSXS.%%V" /v PlayerDebugMode /f >nul 2>&1
  echo Registry flag removed.
)
echo.
echo Restart After Effects to finish. Carousel compositions you already generated stay in your projects.
pause
