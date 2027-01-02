#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cart.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-cart-karp | finops-platform-idp/fi203)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
