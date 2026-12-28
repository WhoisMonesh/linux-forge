#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/file.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-file-k | security-compliance-devsecops/se098)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE098
spec:
  validationFailureAction: Enforce
EOF
