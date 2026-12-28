#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-kiosk-kar | finops-platform-idp/fi243)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI243
spec:
  limits:
    cpu: "100"
EOF
