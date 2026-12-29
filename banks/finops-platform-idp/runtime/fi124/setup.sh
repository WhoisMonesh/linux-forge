#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/meta.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-me | finops-platform-idp/fi124)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
