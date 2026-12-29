#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/meta.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-meta-k | security-compliance-devsecops/se124)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
