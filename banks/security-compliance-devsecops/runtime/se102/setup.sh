#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/form.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-form-k | security-compliance-devsecops/se102)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE102
spec:
  validationFailureAction: Enforce
EOF
