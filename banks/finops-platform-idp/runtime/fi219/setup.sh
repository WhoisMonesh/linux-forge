#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/evt.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-evt-karpe | finops-platform-idp/fi219)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
