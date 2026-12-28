#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/calc.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-calc-k | security-compliance-devsecops/se078)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE078
spec:
  validationFailureAction: Enforce
EOF
