#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/ha.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-ha | finops-platform-idp/fi109)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
