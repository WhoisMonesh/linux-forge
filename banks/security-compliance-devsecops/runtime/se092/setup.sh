#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/docs.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-docs-k | security-compliance-devsecops/se092)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
