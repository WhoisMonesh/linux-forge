#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/forms.yml
---
# Production YAML configuration (traefik-dynamic-router-forms | app-servers-middleware/as071)
http:
  routers:
    forms:
      rule: "Host(`forms.internal`)"
      service: forms-svc
  services:
    forms-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
