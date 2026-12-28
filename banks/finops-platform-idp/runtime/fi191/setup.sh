#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/app.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-app-karpe | finops-platform-idp/fi191)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI191
spec:
  limits:
    cpu: "100"
EOF
