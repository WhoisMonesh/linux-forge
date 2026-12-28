#!/usr/bin/env bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/lattice.yaml
---
# Production YAML configuration (gcp-iam-role-binding-spec-fo | cloud-aws-gcp-azure/cl162)
bindings:
  - role: roles/storage.objectViewer
    members:
      - LEGACY_DRIFT_CL162
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
