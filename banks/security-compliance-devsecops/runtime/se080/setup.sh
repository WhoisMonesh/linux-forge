#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cdn.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cdn-ky | security-compliance-devsecops/se080)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE080
spec:
  validationFailureAction: Enforce
EOF
