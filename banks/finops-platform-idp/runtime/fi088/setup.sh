#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cron.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-cr | finops-platform-idp/fi088)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI088
spec:
  storageGB: 50
EOF
