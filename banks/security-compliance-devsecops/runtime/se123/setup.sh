#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/mesh.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-mesh-k | security-compliance-devsecops/se123)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE123
spec:
  validationFailureAction: Enforce
EOF
