#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/acct.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-acct-karp | finops-platform-idp/fi187)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
