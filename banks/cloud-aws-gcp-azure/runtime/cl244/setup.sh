#!/usr/bin/env bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/delta.yaml
---
# Production YAML configuration (cloud-init-bootstrap-user-da | cloud-aws-gcp-azure/cl244)
#cloud-config
LEGACY_DRIFT_CL244
package_update: true
packages:
  - curl
  - fail2ban
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
