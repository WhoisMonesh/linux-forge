#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/exp.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ex | finops-platform-idp/fi096)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI096
spec:
  storageGB: 50
EOF
