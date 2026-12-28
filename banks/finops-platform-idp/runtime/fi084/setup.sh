#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cli.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-cl | finops-platform-idp/fi084)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI084
spec:
  storageGB: 50
EOF
