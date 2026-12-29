#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/hook.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-hook-k | security-compliance-devsecops/se110)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
