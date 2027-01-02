#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/mail.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-mail-karp | finops-platform-idp/fi245)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  cost_center_unassigned
spec:
  limits:
    cpu: "100"
EOF
