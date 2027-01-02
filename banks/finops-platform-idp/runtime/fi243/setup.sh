#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-kiosk-kar | finops-platform-idp/fi243)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
