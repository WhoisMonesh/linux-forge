#!/usr/bin/env bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/crown.yaml
---
# Production YAML configuration (gcp-iam-role-binding-spec-fo | cloud-aws-gcp-azure/cl140)
bindings:
  - role: roles/storage.objectViewer
    members:
      - LEGACY_DRIFT_CL140
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
