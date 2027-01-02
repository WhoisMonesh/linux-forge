#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/flow.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-flow-karp | finops-platform-idp/fi225)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
