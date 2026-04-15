#!/usr/bin/env bash
set -e

echo "=============================================="
echo "   PWA + FastAPI Deployment Pipeline"
echo "=============================================="
echo

###############################################
# CONFIG
###############################################

APP_NAME="pwa-fastapi-app"
DEPLOY_DIR="/opt/${APP_NAME}"
SERVICE_NAME="${APP_NAME}.service"

echo "Deploy directory: ${DEPLOY_DIR}"
echo

###############################################
# CREATE DEPLOYMENT DIRECTORY
###############################################

echo "Creating deployment directory..."
sudo mkdir -p "${DEPLOY_DIR}"
sudo mkdir -p "${DEPLOY_DIR}/logs"
sudo mkdir -p "${DEPLOY_DIR}/env"
sudo mkdir -p "${DEPLOY_DIR}/app"

###############################################
# COPY PROJECT FILES
###############################################

echo "Copying project files..."
sudo rsync -av --exclude 'venv' --exclude '.git' ./ "${DEPLOY_DIR}/app/"

###############################################
# CREATE ENV FILE
###############################################

echo "Creating environment file..."
cat << 'EOF' | sudo tee "${DEPLOY_DIR}/env/app.env" > /dev/null
ENV=production
APP_NAME=pwa-fastapi-app
BACKEND_PORT=8000
FRONTEND_PORT=8080
EOF

###############################################
# CREATE DOCKER COMPOSE FILE
###############################################

echo "Creating docker-compose.yml..."
cat << 'EOF' | sudo tee "${DEPLOY_DIR}/docker-compose.yml" > /dev/null
services:
  backend:
    build:
      context: ./app
      dockerfile: docker/Dockerfile.backend
    container_name: backend
    restart: always
    env_file:
      - ./env/app.env
    ports:
      - "8000:8000"

  frontend:
    build:
      context: ./app
      dockerfile: docker/Dockerfile.frontend
    container_name: frontend
    restart: always
    ports:
      - "8080:80"

  nginx:
    image: nginx:alpine
    container_name: nginx-proxy
    restart: always
    volumes:
      - ./app/docker/nginx.conf:/etc/nginx/nginx.conf:ro
    ports:
      - "80:80"
    depends_on:
      - backend
      - frontend
EOF

###############################################
# CREATE SYSTEMD SERVICE
###############################################

echo "Creating systemd service..."
cat << EOF | sudo tee "/etc/systemd/system/${SERVICE_NAME}" > /dev/null
[Unit]
Description=PWA + FastAPI Docker Deployment
After=network.target docker.service
Requires=docker.service

[Service]
Type=oneshot
WorkingDirectory=${DEPLOY_DIR}
ExecStart=/usr/bin/docker compose up -d --build
ExecStop=/usr/bin/docker compose down
RemainAfterExit=yes
TimeoutStartSec=0

[Install]
WantedBy=multi-user.target
EOF

###############################################
# ENABLE + START SERVICE
###############################################

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Enabling service..."
sudo systemctl enable "${SERVICE_NAME}"

echo "Starting service..."
sudo systemctl start "${SERVICE_NAME}"

###############################################
# DEPLOYMENT COMPLETE
###############################################

echo
echo "=============================================="
echo " Deployment complete!"
echo "=============================================="
echo
echo "Service name: ${SERVICE_NAME}"
echo "Logs: ${DEPLOY_DIR}/logs"
echo
echo "Useful commands:"
echo "  sudo systemctl status ${SERVICE_NAME}"
echo "  sudo systemctl restart ${SERVICE_NAME}"
echo "  sudo systemctl stop ${SERVICE_NAME}"
echo
echo "Your app is now live on:"
echo "  http://<your-server-ip>"
echo
echo "Zero-downtime restart:"
echo "  sudo systemctl restart ${SERVICE_NAME}"
echo
echo "=============================================="

