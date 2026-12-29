#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/adm.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ad | finops-platform-idp/fi064)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
