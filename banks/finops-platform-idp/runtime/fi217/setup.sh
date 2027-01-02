#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/edge.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-edge-karp | finops-platform-idp/fi217)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
