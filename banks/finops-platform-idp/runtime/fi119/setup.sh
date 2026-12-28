#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ki | finops-platform-idp/fi119)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI119
spec:
  storageGB: 50
EOF
