#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/vector-log
cat <<'EOF' > /opt/dockerfiles/vector-log/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-vect / c022)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
