#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/img.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-im | finops-platform-idp/fi114)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
