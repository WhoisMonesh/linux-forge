#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/fw.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-fw | finops-platform-idp/fi103)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI103
spec:
  storageGB: 50
EOF
