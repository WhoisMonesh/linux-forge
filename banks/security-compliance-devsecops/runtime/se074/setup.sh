#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/blob.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-blob-k | security-compliance-devsecops/se074)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
