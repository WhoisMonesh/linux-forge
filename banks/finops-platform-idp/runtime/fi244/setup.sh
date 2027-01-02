#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/log.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-log-karpe | finops-platform-idp/fi244)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
