#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/inv.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-inv-ky | security-compliance-devsecops/se116)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE116
spec:
  validationFailureAction: Enforce
EOF
