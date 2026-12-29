#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/auth.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-auth-k | security-compliance-devsecops/se069)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
