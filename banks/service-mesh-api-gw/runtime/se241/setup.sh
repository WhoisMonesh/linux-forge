#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/job.yaml
---
# Production YAML configuration (kong-declarative-route-job-k | service-mesh-api-gw/se241)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE241
    url: http://127.0.0.1:8654
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
