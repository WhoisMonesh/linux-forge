#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/bak.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-bak-ky | security-compliance-devsecops/se071)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
