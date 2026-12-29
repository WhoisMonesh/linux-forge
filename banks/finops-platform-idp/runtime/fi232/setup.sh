#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/gw.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-gw-karpen | finops-platform-idp/fi232)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
