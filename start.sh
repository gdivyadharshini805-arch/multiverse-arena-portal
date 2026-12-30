#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

echo "🚀 Starting Multiverse Study Arena..."

if [ ! -f backend/.env ]; then
  cp backend/.env.example backend/.env
  echo "ℹ️  Created backend/.env from template. Paste your FREE Groq API key there anytime!"
fi

if [ ! -d frontend/dist ]; then
  echo "📦 Building frontend..."
  (cd frontend && npm install && npm run build)
fi

echo "🐍 Installing Python dependencies (if needed)..."
python3 -m pip install -q -r backend/requirements.txt

echo "✨ Launching server at http://localhost:8000"
python3 -m uvicorn main:app --app-dir backend --host 0.0.0.0 --port 8000
