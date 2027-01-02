#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/app.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-app-karpe | finops-platform-idp/fi191)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
