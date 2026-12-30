@echo off
title Multiverse Study Arena
cd /d "%~dp0"

echo Starting Multiverse Study Arena...

if not exist "backend\.env" (
  copy "backend\.env.example" "backend\.env" >nul
  echo Created backend\.env from template. Add your FREE Groq API key from https://console.groq.com/keys
)

if not exist "frontend\dist" (
  echo Installing and building frontend...
  cd frontend
  call npm install
  call npm run build
  cd ..
)

echo Installing Python dependencies...
python -m pip install -q -r backend\requirements.txt

echo Opening server at http://localhost:8000
start "" http://localhost:8000
python -m uvicorn main:app --app-dir backend --host 0.0.0.0 --port 8000
pause
