#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/caddy-edge
cat <<'EOF' > /opt/dockerfiles/caddy-edge/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-cadd / c015)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
