#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/evt.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-evt-ky | security-compliance-devsecops/se095)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
