#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/adm.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-adm-karpe | finops-platform-idp/fi188)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI188
spec:
  limits:
    cpu: "100"
EOF
