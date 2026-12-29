#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/grpc.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-grpc-k | security-compliance-devsecops/se107)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
