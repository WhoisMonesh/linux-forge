#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/key.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-key-ky | security-compliance-devsecops/se118)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
