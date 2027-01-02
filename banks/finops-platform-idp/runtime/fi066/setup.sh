#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/api.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ap | finops-platform-idp/fi066)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
