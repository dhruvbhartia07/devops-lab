#!/bin/bash

set -e

SERVICE_NAME="node-app-container"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}.service"
CONTAINER_NAME="node-app"

ACTION=$1
IMAGE_NAME=${2:-dhruvbhartia07/unstable-app:v1}

if [ "$ACTION" == "up" ]; then
  echo "Setting up service with image: $IMAGE_NAME"

  sudo tee $SERVICE_FILE > /dev/null <<EOF
[Unit]
Description=Node App

[Service]
ExecStartPre=-/usr/bin/docker rm -f ${CONTAINER_NAME}
ExecStart=/usr/bin/docker run --name ${CONTAINER_NAME} -p 3000:3000 ${IMAGE_NAME}
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

  echo "Reloading systemd..."
  sudo systemctl daemon-reload

  echo "Starting service..."
  sudo systemctl start $SERVICE_NAME

  echo "Enabling service..."
  sudo systemctl enable $SERVICE_NAME

  echo "App Started."

elif [ "$ACTION" == "down" ]; then
  echo "Cleaning up..."

  echo "Stopping service..."
  sudo systemctl stop $SERVICE_NAME || true

  echo "Disabling service..."
  sudo systemctl disable $SERVICE_NAME || true

  echo "Removing service file..."
  sudo rm -f $SERVICE_FILE

  echo "Reloading systemd..."
  sudo systemctl daemon-reload

  echo "Removing container..."
  sudo docker rm -f $CONTAINER_NAME || true

  echo "Cleanup complete."

else
  echo "Usage: $0 {up|down} [image]"
  exit 1
fi