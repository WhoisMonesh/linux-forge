#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/acct.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-acct-k | security-compliance-devsecops/se063)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE063
spec:
  validationFailureAction: Enforce
EOF
