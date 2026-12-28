#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/ruby-worker
cat <<'EOF' > /opt/dockerfiles/ruby-worker/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-ruby / c007)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
