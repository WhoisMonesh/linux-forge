#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/fw.yaml
---
# Production YAML configuration (kong-declarative-route-fw-ko | service-mesh-api-gw/se227)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE227
    url: http://127.0.0.1:8640
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
