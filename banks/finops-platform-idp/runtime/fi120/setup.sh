#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/log.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-lo | finops-platform-idp/fi120)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
