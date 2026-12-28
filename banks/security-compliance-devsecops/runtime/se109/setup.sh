#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/ha.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-ha-kyv | security-compliance-devsecops/se109)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE109
spec:
  validationFailureAction: Enforce
EOF
