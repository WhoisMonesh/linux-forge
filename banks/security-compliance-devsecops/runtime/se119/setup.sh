#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-kiosk- | security-compliance-devsecops/se119)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE119
spec:
  validationFailureAction: Enforce
EOF
