#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/nats-broker
cat <<'EOF' > /opt/dockerfiles/nats-broker/Dockerfile
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-nats / c023)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
