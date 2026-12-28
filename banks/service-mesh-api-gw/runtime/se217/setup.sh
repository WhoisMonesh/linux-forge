#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/edge.yaml
---
# Production YAML configuration (kong-declarative-route-edge- | service-mesh-api-gw/se217)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE217
    url: http://127.0.0.1:8630
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
