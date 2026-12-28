#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/blob.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-bl | finops-platform-idp/fi074)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI074
spec:
  storageGB: 50
EOF
