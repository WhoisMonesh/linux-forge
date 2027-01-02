#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cdn.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-cdn-karpe | finops-platform-idp/fi204)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
