#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cms.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cms-ky | security-compliance-devsecops/se085)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE085
spec:
  validationFailureAction: Enforce
EOF
