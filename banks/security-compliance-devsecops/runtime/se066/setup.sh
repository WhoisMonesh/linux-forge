#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/api.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-api-ky | security-compliance-devsecops/se066)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE066
spec:
  validationFailureAction: Enforce
EOF
