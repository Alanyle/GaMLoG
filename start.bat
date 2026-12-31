@echo off
chcp 65001 >nul
title PLAYLOG - сервер
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 goto :no_node

node --disable-warning=ExperimentalWarning server\index.js
if errorlevel 1 goto :failed
exit /b 0

:no_node
echo.
echo   Node.js не найден.
echo   Установите Node.js 22.5 или новее с https://nodejs.org/ и запустите start.bat снова.
echo.
pause
exit /b 1

:failed
echo.
echo   Сервер завершился с ошибкой.
echo   Если порт 4370 уже занят, закройте другой экземпляр PLAYLOG или задайте другой порт:
echo       set PORT=4380
echo       start.bat
echo.
pause
exit /b 1
