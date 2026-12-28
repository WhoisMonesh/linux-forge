#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/ing.yaml
---
# Production YAML configuration (kong-declarative-route-ing-k | service-mesh-api-gw/se239)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE239
    url: http://127.0.0.1:8652
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
