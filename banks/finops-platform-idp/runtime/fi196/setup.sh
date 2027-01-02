#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/batch.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-batch-kar | finops-platform-idp/fi196)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
