#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cron.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-cr | finops-platform-idp/fi088)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
