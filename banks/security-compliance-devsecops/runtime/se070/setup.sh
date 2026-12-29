#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/auto.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-auto-k | security-compliance-devsecops/se070)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
