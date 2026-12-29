#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/app.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-app-ky | security-compliance-devsecops/se067)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
