#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fw.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-fw-karpen | finops-platform-idp/fi227)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI227
spec:
  limits:
    cpu: "100"
EOF
