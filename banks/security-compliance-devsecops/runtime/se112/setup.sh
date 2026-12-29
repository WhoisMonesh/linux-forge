#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/iam.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-iam-ky | security-compliance-devsecops/se112)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
