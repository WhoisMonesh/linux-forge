#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/bus.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-bus-karpe | finops-platform-idp/fi200)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI200
spec:
  limits:
    cpu: "100"
EOF
