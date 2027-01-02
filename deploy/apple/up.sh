#!/usr/bin/env bash
set -euo pipefail

# Native Apple Silicon `container` CLI (macOS 26+) launcher for linux-forge.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
cd "$REPO_ROOT"

if ! command -v container >/dev/null 2>&1; then
  echo "ERROR: Apple 'container' CLI not found. Install on macOS 26+ Apple Silicon via: brew install container" >&2
  exit 1
fi

IMAGE_TAG="linux-forge/lab-node:latest"
CONTAINER_NAME="linux-forge-lab-node"
VERSION="$(cat VERSION 2>/dev/null || echo '0.8.0')"
COMMIT="$(git rev-parse --short HEAD 2>/dev/null || echo 'dev')"
BUILT_AT="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

echo "==> Starting Apple container runtime (macOS 26+ native micro-VM)..."
container system kernel set --recommended >/dev/null 2>&1 || true
container system start --disable-kernel-install >/dev/null 2>&1 || container system start >/dev/null 2>&1 || true

# Copy optional corporate root CA into gitignored deploy/certs/ (never committed).
if [ -n "${LF_EXTRA_CA_CERT:-}" ] && [ -f "${LF_EXTRA_CA_CERT}" ]; then
  mkdir -p deploy/certs
  cp "${LF_EXTRA_CA_CERT}" deploy/certs/extra-ca.crt
  echo "  ✓ Bundled extra CA certificate from LF_EXTRA_CA_CERT"
fi

# Apple container 1.8+ quirk: overwriting an existing local image tag fails with `descriptor mismatch`.
echo "==> Clearing previous container/image tag to avoid Apple container descriptor mismatch..."
container stop "$CONTAINER_NAME" >/dev/null 2>&1 || true
container rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
container image rm "$IMAGE_TAG" >/dev/null 2>&1 || true

BUILD_ARGS=(
  --build-arg "LF_VERSION=${VERSION}"
  --build-arg "LF_COMMIT=${COMMIT}"
  --build-arg "LF_CHANNEL=main"
  --build-arg "LF_BUILT_AT=${BUILT_AT}"
)
[ -n "${HTTP_PROXY:-}" ] && BUILD_ARGS+=(--build-arg "HTTP_PROXY=${HTTP_PROXY}")
[ -n "${HTTPS_PROXY:-}" ] && BUILD_ARGS+=(--build-arg "HTTPS_PROXY=${HTTPS_PROXY}")
[ "${LF_CURL_INSECURE:-0}" = "1" ] && BUILD_ARGS+=(--build-arg "LF_CURL_INSECURE=1")

echo "==> Building ${IMAGE_TAG} (v${VERSION} @ ${COMMIT})..."
container build -t "$IMAGE_TAG" "${BUILD_ARGS[@]}" -f deploy/linux/Dockerfile deploy/linux

echo "==> Launching ${CONTAINER_NAME}..."
container run -d --name "$CONTAINER_NAME" --hostname srv-apple-01 "$IMAGE_TAG" sleep infinity

echo ""
echo "✓ Native Apple container lab node is READY (${CONTAINER_NAME})!"
echo "  Run server attached to real container: ./lf up --profile apple"
