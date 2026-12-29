#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/alert.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-alert- | security-compliance-devsecops/se065)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
