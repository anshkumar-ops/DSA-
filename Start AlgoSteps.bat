@echo off
setlocal
cd /d "%~dp0"
title AlgoSteps - Data Structures Mini Project

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed or is not on PATH.
  echo Install Node.js 18.18 or newer from https://nodejs.org/ and reopen this file.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo npm was not found. Reinstall Node.js with the npm option enabled.
  echo.
  pause
  exit /b 1
)

if not exist "node_modules\next\package.json" (
  echo First-time setup: downloading project packages. This can take a few minutes.
  call npm ci
  if errorlevel 1 (
    echo.
    echo Setup failed. Check the internet connection and try again.
    pause
    exit /b 1
  )
)

echo Starting AlgoSteps. Keep this window open while you present.
start "" /b cmd /c "timeout /t 6 /nobreak >nul & start http://localhost:3000"
call npm run dev -- --port 3000
pause
