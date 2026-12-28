#!/usr/bin/env bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/helix.yaml
---
# Production YAML configuration (gcp-iam-role-binding-spec-fo | cloud-aws-gcp-azure/cl154)
bindings:
  - role: roles/storage.objectViewer
    members:
      - LEGACY_DRIFT_CL154
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
