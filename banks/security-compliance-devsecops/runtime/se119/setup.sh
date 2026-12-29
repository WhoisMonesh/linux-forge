#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-kiosk- | security-compliance-devsecops/se119)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
