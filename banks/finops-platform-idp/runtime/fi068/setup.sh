#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/arch.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ar | finops-platform-idp/fi068)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
