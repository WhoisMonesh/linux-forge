#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/edge.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ed | finops-platform-idp/fi093)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  cost_center_unassigned
spec:
  storageGB: 50
EOF
