#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ci.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-ci-karpen | finops-platform-idp/fi207)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI207
spec:
  limits:
    cpu: "100"
EOF
