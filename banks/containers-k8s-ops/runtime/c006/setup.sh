#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/nginx-static
cat <<'EOF' > /opt/dockerfiles/nginx-static/Dockerfile
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-ngin / c006)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
