#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cache.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cache- | security-compliance-devsecops/se077)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE077
spec:
  validationFailureAction: Enforce
EOF
