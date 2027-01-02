#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cli.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-cli-karpe | finops-platform-idp/fi208)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
