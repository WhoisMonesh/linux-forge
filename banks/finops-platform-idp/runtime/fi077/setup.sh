#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cache.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ca | finops-platform-idp/fi077)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI077
spec:
  storageGB: 50
EOF
