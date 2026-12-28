#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/etl.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-et | finops-platform-idp/fi094)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI094
spec:
  storageGB: 50
EOF
