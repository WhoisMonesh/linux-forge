#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/dns.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-dn | finops-platform-idp/fi091)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  deprecated_policy_val
spec:
  storageGB: 50
EOF
