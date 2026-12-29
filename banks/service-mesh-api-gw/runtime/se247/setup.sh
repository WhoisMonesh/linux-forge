#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/mesh.yaml
---
# Production YAML configuration (kong-declarative-route-mesh- | service-mesh-api-gw/se247)
_format_version: "3.0"
services:
  - deprecated_mesh_val
    url: http://127.0.0.1:8660
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
