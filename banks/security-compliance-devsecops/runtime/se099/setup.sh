#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/fin.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-fin-ky | security-compliance-devsecops/se099)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
