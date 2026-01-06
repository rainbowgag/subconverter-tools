#!/bin/bash
set -e

CONTAINER_NAME="subconverter-extended"
IMAGE_NAME="aethersailor/subconverter-extended:latest"
PORT_MAPPING="25500:25500"

echo "========================================"
echo " SubConverter-Extended Update Script"
echo "========================================"

echo "[1/4] Pull latest image..."
docker pull ${IMAGE_NAME}

echo "[2/4] Stop & remove old container (if exists)..."
docker rm -f ${CONTAINER_NAME} 2>/dev/null || true

echo "[3/4] Start new container..."
docker run -d \
  --name ${CONTAINER_NAME} \
  -p ${PORT_MAPPING} \
  --restart unless-stopped \
  ${IMAGE_NAME}

echo "[4/4] Verify container status..."
docker ps --filter name=${CONTAINER_NAME}

echo "========================================"
echo " Update finished successfully"
echo "========================================"
