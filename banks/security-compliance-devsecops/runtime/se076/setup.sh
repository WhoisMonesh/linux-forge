#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/bus.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-bus-ky | security-compliance-devsecops/se076)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE076
spec:
  validationFailureAction: Enforce
EOF
