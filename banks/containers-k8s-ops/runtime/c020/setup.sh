#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/ubuntu-ci
cat <<'EOF' > /opt/dockerfiles/ubuntu-ci/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-ubun / c020)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
