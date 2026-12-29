#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ci.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-ci-karpen | finops-platform-idp/fi207)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
