#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/acct.yaml
---
# Production YAML configuration (kong-declarative-route-acct- | service-mesh-api-gw/se187)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8600
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
