#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/arch.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-arch-karp | finops-platform-idp/fi192)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI192
spec:
  limits:
    cpu: "100"
EOF
