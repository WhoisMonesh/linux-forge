#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/edge.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-edge-k | security-compliance-devsecops/se093)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
