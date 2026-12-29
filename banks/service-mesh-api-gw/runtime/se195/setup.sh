#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/bak.yaml
---
# Production YAML configuration (kong-declarative-route-bak-k | service-mesh-api-gw/se195)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8608
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
