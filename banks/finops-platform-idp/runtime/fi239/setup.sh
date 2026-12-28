#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ing.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-ing-karpe | finops-platform-idp/fi239)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI239
spec:
  limits:
    cpu: "100"
EOF
