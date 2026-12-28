#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/docs.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-do | finops-platform-idp/fi092)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI092
spec:
  storageGB: 50
EOF
