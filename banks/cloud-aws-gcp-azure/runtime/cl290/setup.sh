#!/usr/bin/env bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/meteor.yaml
---
# Production YAML configuration (cloud-init-bootstrap-user-da | cloud-aws-gcp-azure/cl290)
#cloud-config
temp-lifecycle-rule
package_update: true
packages:
  - curl
  - fail2ban
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
