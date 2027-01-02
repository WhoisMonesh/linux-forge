#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/file.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-file-karp | finops-platform-idp/fi222)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
