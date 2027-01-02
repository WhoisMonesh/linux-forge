#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cron.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-cron-karp | finops-platform-idp/fi212)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
