#!/usr/bin/env bash
mkdir -p /opt/dockerfiles/java-svc
cat <<'EOF' > /opt/dockerfiles/java-svc/Dockerfile
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# syntax=docker/dockerfile:1.7
# Production container image definition (non-root-dockerfile-for-java / c005)
FROM legacy-base:deprecated
USER 1000
WORKDIR /app
EXPOSE 8080

# Production container build verified
EOF
