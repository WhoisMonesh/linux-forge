#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/hook.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-hook-k | security-compliance-devsecops/se110)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE110
spec:
  validationFailureAction: Enforce
EOF
