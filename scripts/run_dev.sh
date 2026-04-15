#!/usr/bin/env bash
set -e

echo "========================================"
echo "  PWA + FastAPI Development Environment"
echo "========================================"
echo

###############################################
# MENU
###############################################

echo "Choose what to run:"
echo "1) Backend (FastAPI)"
echo "2) Frontend (Static server)"
echo "3) Docker (backend + frontend)"
echo "4) Run ALL (backend + frontend + docker)"
echo "5) Exit"
echo

read -p "Enter choice [1-5]: " CHOICE
echo

###############################################
# BACKEND
###############################################

run_backend() {
  echo "Starting FastAPI backend..."
  cd backend
  if [ ! -d "venv" ]; then
    echo "Creating Python venv..."
    python3 -m venv venv
  fi
  source venv/bin/activate
  pip install fastapi uvicorn > /dev/null 2>&1 || true
  uvicorn app.main:app --reload
}

###############################################
# FRONTEND
###############################################

run_frontend() {
  echo "Starting frontend static server..."
  cd frontend

  # Try Python's built-in server
  if command -v python3 >/dev/null 2>&1; then
    echo "Serving frontend at http://localhost:8080"
    python3 -m http.server 8080
    return
  fi

  # Try Node's http-server
  if command -v npx >/dev/null 2>&1; then
    echo "Serving frontend at http://localhost:8080"
    npx http-server -p 8080
    return
  fi

  echo "No static server found. Install one of:"
  echo " - Python 3"
  echo " - Node.js + http-server"
}

###############################################
# DOCKER
###############################################

run_docker() {
  echo "Starting Docker environment..."
  cd docker
  docker compose up --build
}

###############################################
# RUN ALL
###############################################

run_all() {
  echo "Running backend + frontend + docker in parallel..."
  echo

  # Backend
  (cd backend && \
    source venv/bin/activate 2>/dev/null || python3 -m venv venv && source venv/bin/activate && pip install fastapi uvicorn && \
    uvicorn app.main:app --reload) &

  BACKEND_PID=$!

  # Frontend
  (cd frontend && python3 -m http.server 8080) &
  FRONTEND_PID=$!

  # Docker
  (cd docker && docker compose up --build) &
  DOCKER_PID=$!

  echo "Backend PID:  $BACKEND_PID"
  echo "Frontend PID: $FRONTEND_PID"
  echo "Docker PID:   $DOCKER_PID"
  echo
  echo "Press CTRL+C to stop everything."

  wait
}

###############################################
# EXECUTE CHOICE
###############################################

case $CHOICE in
  1) run_backend ;;
  2) run_frontend ;;
  3) run_docker ;;
  4) run_all ;;
  5) echo "Goodbye."; exit 0 ;;
  *) echo "Invalid choice."; exit 1 ;;
esac

