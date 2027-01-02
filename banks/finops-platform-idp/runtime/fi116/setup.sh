#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/inv.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-in | finops-platform-idp/fi116)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
