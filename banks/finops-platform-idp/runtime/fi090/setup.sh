#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/db.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-db | finops-platform-idp/fi090)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
