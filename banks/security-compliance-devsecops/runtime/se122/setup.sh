#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/map.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-map-ky | security-compliance-devsecops/se122)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE122
spec:
  validationFailureAction: Enforce
EOF
