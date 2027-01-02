#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fed.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-fed-karpe | finops-platform-idp/fi221)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
