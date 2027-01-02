#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/auto.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-au | finops-platform-idp/fi070)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
