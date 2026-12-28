#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/data.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-data-k | security-compliance-devsecops/se089)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE089
spec:
  validationFailureAction: Enforce
EOF
