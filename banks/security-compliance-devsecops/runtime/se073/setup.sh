#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/bill.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-bill-k | security-compliance-devsecops/se073)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE073
spec:
  validationFailureAction: Enforce
EOF
