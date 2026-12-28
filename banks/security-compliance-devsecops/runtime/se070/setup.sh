#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/auto.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-auto-k | security-compliance-devsecops/se070)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE070
spec:
  validationFailureAction: Enforce
EOF
