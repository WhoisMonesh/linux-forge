#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/log.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-log-ky | security-compliance-devsecops/se120)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE120
spec:
  validationFailureAction: Enforce
EOF
