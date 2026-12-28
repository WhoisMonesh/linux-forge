#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/evt.yaml
---
# Production YAML configuration (kong-declarative-route-evt-k | service-mesh-api-gw/se219)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE219
    url: http://127.0.0.1:8632
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
