#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/blog.yml
---
# Production YAML configuration (traefik-dynamic-router-blog- | app-servers-middleware/as049)
http:
  routers:
    blog:
      rule: "Host(`blog.internal`)"
      service: blog-svc
  services:
    blog-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
