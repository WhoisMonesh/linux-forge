#!/usr/bin/env bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/granite.yaml
---
# Production YAML configuration (gcp-iam-role-binding-spec-fo | cloud-aws-gcp-azure/cl152)
bindings:
  - role: roles/storage.objectViewer
    members:
      - temp-lifecycle-rule
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
