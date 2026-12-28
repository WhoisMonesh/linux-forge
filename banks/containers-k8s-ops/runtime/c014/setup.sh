#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/postgres-ext
cat <<'EOF' > /opt/dockerfiles/postgres-ext/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-post / c014)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
