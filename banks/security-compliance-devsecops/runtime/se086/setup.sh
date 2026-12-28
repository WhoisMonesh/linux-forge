#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/core.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-core-k | security-compliance-devsecops/se086)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE086
spec:
  validationFailureAction: Enforce
EOF
