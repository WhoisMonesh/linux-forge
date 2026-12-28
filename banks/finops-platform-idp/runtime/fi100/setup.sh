#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/flag.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-fl | finops-platform-idp/fi100)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI100
spec:
  storageGB: 50
EOF
