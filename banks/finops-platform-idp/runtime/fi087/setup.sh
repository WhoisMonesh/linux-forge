#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/crm.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-cr | finops-platform-idp/fi087)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI087
spec:
  storageGB: 50
EOF
