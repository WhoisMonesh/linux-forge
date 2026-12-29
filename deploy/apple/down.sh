#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="linux-forge-lab-node"
IMAGE_TAG="linux-forge/lab-node:latest"

if ! command -v container >/dev/null 2>&1; then
  echo "Apple 'container' CLI not installed — nothing to stop."
  exit 0
fi

echo "==> Stopping & removing ${CONTAINER_NAME}..."
container stop "$CONTAINER_NAME" >/dev/null 2>&1 || true
container rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
if [ "${1:-}" = "--rmi" ]; then
  container image rm "$IMAGE_TAG" >/dev/null 2>&1 || true
fi
echo "✓ Apple container cleanup complete."
