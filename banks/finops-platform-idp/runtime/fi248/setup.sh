#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/meta.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-meta-karp | finops-platform-idp/fi248)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
