#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ha.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-ha-karpen | finops-platform-idp/fi233)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
