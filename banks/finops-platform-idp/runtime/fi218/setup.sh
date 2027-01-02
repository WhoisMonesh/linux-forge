#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/etl.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-etl-karpe | finops-platform-idp/fi218)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
