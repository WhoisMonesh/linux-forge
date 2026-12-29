#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/exp.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-exp-karpe | finops-platform-idp/fi220)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
