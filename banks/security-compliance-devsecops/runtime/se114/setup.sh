#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/img.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-img-ky | security-compliance-devsecops/se114)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
