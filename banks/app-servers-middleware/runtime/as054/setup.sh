#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/chat.yml
---
# Production YAML configuration (traefik-dynamic-router-chat- | app-servers-middleware/as054)
http:
  routers:
    chat:
      rule: "Host(`chat.internal`)"
      service: chat-svc
  services:
    chat-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
