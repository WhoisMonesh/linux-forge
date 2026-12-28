#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/boot.yaml
---
# Production YAML configuration (kong-declarative-route-boot- | service-mesh-api-gw/se199)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE199
    url: http://127.0.0.1:8612
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
