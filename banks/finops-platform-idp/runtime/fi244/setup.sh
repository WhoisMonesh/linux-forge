#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/log.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-log-karpe | finops-platform-idp/fi244)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI244
spec:
  limits:
    cpu: "100"
EOF
