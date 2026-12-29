#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/file.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-file-karp | finops-platform-idp/fi222)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
