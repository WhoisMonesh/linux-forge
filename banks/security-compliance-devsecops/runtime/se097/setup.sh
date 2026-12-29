#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/fed.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-fed-ky | security-compliance-devsecops/se097)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
