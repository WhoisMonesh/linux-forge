#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/geo.yaml
---
# Production YAML configuration (kong-declarative-route-geo-k | service-mesh-api-gw/se228)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8641
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
