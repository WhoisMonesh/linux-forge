#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/edge.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-edge-k | security-compliance-devsecops/se093)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE093
spec:
  validationFailureAction: Enforce
EOF
