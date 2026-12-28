#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/bak.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ba | finops-platform-idp/fi071)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI071
spec:
  storageGB: 50
EOF
