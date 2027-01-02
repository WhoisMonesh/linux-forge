#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/boot.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-bo | finops-platform-idp/fi075)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
