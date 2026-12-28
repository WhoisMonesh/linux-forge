#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cms.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-cm | finops-platform-idp/fi085)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI085
spec:
  storageGB: 50
EOF
