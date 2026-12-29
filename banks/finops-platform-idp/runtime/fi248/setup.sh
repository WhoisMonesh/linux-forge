#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/meta.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-meta-karp | finops-platform-idp/fi248)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
