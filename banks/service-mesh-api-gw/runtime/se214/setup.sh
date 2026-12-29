#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/db.yaml
---
# Production YAML configuration (kong-declarative-route-db-ko | service-mesh-api-gw/se214)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8627
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
