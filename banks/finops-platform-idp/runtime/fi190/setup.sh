#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/api.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-api-karpe | finops-platform-idp/fi190)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
