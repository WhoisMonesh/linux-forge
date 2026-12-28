#!/usr/bin/env bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/meadow.yaml
---
# Production YAML configuration (cloud-init-bootstrap-user-da | cloud-aws-gcp-azure/cl287)
#cloud-config
LEGACY_DRIFT_CL287
package_update: true
packages:
  - curl
  - fail2ban
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
