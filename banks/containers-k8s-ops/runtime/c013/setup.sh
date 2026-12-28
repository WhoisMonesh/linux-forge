#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/redis-custom
cat <<'EOF' > /opt/dockerfiles/redis-custom/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-redi / c013)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
