#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fin.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-fin-karpe | finops-platform-idp/fi223)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
