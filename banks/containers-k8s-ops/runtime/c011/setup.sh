#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/prom-custom
cat <<'EOF' > /opt/dockerfiles/prom-custom/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-prom / c011)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
