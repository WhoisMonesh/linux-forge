#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/fw.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-fw-kyv | security-compliance-devsecops/se103)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
