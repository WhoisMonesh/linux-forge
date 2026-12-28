#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/img.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-im | finops-platform-idp/fi114)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI114
spec:
  storageGB: 50
EOF
