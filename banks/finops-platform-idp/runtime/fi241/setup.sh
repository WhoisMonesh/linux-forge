#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/job.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-job-karpe | finops-platform-idp/fi241)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI241
spec:
  limits:
    cpu: "100"
EOF
