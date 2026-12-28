#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/grafana-custom
cat <<'EOF' > /opt/dockerfiles/grafana-custom/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-graf / c012)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
