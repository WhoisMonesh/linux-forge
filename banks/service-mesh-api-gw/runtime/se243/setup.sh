#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/kiosk.yaml
---
# Production YAML configuration (kong-declarative-route-kiosk | service-mesh-api-gw/se243)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE243
    url: http://127.0.0.1:8656
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
