#!/usr/bin/env bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/falcon.yaml
---
# Production YAML configuration (gcp-iam-role-binding-spec-fo | cloud-aws-gcp-azure/cl145)
bindings:
  - role: roles/storage.objectViewer
    members:
      - LEGACY_DRIFT_CL145
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
