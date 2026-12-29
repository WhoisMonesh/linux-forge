#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/hr.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-hr-kyv | security-compliance-devsecops/se111)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
