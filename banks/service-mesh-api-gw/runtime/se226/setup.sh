#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/form.yaml
---
# Production YAML configuration (kong-declarative-route-form- | service-mesh-api-gw/se226)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE226
    url: http://127.0.0.1:8639
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
