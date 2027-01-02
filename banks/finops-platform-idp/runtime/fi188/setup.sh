#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/adm.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-adm-karpe | finops-platform-idp/fi188)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
