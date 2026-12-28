#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/flag.yaml
---
# Production YAML configuration (kong-declarative-route-flag- | service-mesh-api-gw/se224)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE224
    url: http://127.0.0.1:8637
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
