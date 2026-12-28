#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/flag.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-flag-k | security-compliance-devsecops/se100)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE100
spec:
  validationFailureAction: Enforce
EOF
