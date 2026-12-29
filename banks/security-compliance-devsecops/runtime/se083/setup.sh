#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/ci.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-ci-kyv | security-compliance-devsecops/se083)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
