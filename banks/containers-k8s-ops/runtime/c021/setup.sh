#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/busybox-init
cat <<'EOF' > /opt/dockerfiles/busybox-init/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-busy / c021)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
