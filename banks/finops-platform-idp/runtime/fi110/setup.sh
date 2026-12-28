#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/hook.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ho | finops-platform-idp/fi110)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI110
spec:
  storageGB: 50
EOF
