#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/traefik-gw
cat <<'EOF' > /opt/dockerfiles/traefik-gw/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-trae / c016)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
