#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/idx.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-idx-ky | security-compliance-devsecops/se113)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE113
spec:
  validationFailureAction: Enforce
EOF
