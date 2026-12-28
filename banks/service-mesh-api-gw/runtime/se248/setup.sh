#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/meta.yaml
---
# Production YAML configuration (kong-declarative-route-meta- | service-mesh-api-gw/se248)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE248
    url: http://127.0.0.1:8661
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
