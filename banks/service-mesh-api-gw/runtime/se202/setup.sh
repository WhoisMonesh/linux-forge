#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/calc.yaml
---
# Production YAML configuration (kong-declarative-route-calc- | service-mesh-api-gw/se202)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8615
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
