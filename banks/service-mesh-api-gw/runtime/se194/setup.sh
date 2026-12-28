#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/auto.yaml
---
# Production YAML configuration (kong-declarative-route-auto- | service-mesh-api-gw/se194)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE194
    url: http://127.0.0.1:8607
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
