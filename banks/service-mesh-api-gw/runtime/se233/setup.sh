#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/ha.yaml
---
# Production YAML configuration (kong-declarative-route-ha-ko | service-mesh-api-gw/se233)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE233
    url: http://127.0.0.1:8646
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
