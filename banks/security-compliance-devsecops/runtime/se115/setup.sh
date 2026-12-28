#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/ing.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-ing-ky | security-compliance-devsecops/se115)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE115
spec:
  validationFailureAction: Enforce
EOF
