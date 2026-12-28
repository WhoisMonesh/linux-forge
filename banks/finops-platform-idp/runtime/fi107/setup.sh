#!/usr/bin/env bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/grpc.yaml
# Kubernetes / Cloud-Native Manifest (crossplane-resource-claim-gr | finops-platform-idp/fi107)
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  LEGACY_DRIFT_FI107
spec:
  storageGB: 50
EOF
