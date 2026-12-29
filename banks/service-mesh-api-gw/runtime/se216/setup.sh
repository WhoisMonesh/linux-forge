#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/docs.yaml
---
# Production YAML configuration (kong-declarative-route-docs- | service-mesh-api-gw/se216)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8629
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
