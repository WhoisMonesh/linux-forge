#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ki | finops-platform-idp/fi119)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
