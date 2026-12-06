@echo off
chcp 65001 >nul
cd /d "%~dp0"
set ELECTRON_RUN_AS_NODE=

echo === Сборка Tako.player для Windows x64 ===
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo ОШИБКА: Node.js не найден. Установите Node.js 20 или новее.
  goto :failed
)
where npm >nul 2>nul
if errorlevel 1 (
  echo ОШИБКА: npm не найден. Переустановите Node.js с npm.
  goto :failed
)

if not exist "node_modules\electron-builder\package.json" (
  echo Устанавливаю зависимости проекта...
  call npm install --no-audit --no-fund
  if errorlevel 1 goto :failed
)

echo Запускаю сборку установщика...
call npm run dist
if errorlevel 1 goto :failed

echo.
echo Сборка завершена. Установщик находится в папке dist.
start "" "%~dp0dist"
pause
exit /b 0

:failed
echo.
echo Сборка не удалась. Проверьте сообщение об ошибке выше.
pause
exit /b 1