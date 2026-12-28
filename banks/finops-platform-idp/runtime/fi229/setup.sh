#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/git.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-git-karpe | finops-platform-idp/fi229)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI229
spec:
  limits:
    cpu: "100"
EOF
