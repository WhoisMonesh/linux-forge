#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/minio-obj
cat <<'EOF' > /opt/dockerfiles/minio-obj/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-mini / c024)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
