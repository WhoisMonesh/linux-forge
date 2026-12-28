#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/geo.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-geo-ky | security-compliance-devsecops/se104)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE104
spec:
  validationFailureAction: Enforce
EOF
