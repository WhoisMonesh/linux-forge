#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/core.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-co | finops-platform-idp/fi086)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI086
spec:
  storageGB: 50
EOF
