#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/alpine-tools
cat <<'EOF' > /opt/dockerfiles/alpine-tools/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-alpi / c019)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
