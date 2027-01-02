#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/alert.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-alert-kar | finops-platform-idp/fi189)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
