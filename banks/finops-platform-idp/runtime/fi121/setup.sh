#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/mail.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ma | finops-platform-idp/fi121)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI121
spec:
  storageGB: 50
EOF
