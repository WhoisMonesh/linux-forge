#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/grpc.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-grpc-karp | finops-platform-idp/fi231)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  deprecated_policy_val
spec:
  limits:
    cpu: "100"
EOF
