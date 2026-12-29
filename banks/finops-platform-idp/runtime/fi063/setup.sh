#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/acct.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ac | finops-platform-idp/fi063)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
