#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/app.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ap | finops-platform-idp/fi067)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
