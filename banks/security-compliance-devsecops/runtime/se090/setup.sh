#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/db.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-db-kyv | security-compliance-devsecops/se090)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE090
spec:
  validationFailureAction: Enforce
EOF
