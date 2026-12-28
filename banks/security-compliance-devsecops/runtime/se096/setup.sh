#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/exp.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-exp-ky | security-compliance-devsecops/se096)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE096
spec:
  validationFailureAction: Enforce
EOF
