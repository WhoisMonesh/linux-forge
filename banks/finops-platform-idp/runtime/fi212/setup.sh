#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cron.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-cron-karp | finops-platform-idp/fi212)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
