#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/flow.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-fl | finops-platform-idp/fi101)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
