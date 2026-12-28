#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cli.yaml
---
# Production YAML configuration (kong-declarative-route-cli-k | service-mesh-api-gw/se208)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE208
    url: http://127.0.0.1:8621
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
