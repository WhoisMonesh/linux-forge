#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cert.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cert-k | security-compliance-devsecops/se081)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE081
spec:
  validationFailureAction: Enforce
EOF
