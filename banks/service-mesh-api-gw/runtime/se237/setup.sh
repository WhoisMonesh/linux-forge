#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/idx.yaml
---
# Production YAML configuration (kong-declarative-route-idx-k | service-mesh-api-gw/se237)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE237
    url: http://127.0.0.1:8650
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
