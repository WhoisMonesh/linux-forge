#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/flow.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-flow-k | security-compliance-devsecops/se101)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE101
spec:
  validationFailureAction: Enforce
EOF
