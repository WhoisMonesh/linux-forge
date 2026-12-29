#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/git.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-gi | finops-platform-idp/fi105)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
