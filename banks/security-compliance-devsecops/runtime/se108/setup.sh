#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/gw.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-gw-kyv | security-compliance-devsecops/se108)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE108
spec:
  validationFailureAction: Enforce
EOF
