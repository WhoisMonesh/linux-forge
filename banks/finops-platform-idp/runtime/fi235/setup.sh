#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/hr.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-hr-karpen | finops-platform-idp/fi235)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
