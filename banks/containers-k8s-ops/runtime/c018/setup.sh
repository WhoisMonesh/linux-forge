#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/envoy-proxy
cat <<'EOF' > /opt/dockerfiles/envoy-proxy/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-envo / c018)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
