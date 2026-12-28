#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cms.yaml
---
# Production YAML configuration (kong-declarative-route-cms-k | service-mesh-api-gw/se209)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE209
    url: http://127.0.0.1:8622
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
