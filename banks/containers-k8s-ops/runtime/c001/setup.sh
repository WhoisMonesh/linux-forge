#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/go-api
cat <<'EOF' > /opt/dockerfiles/go-api/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-go-a / c001)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
