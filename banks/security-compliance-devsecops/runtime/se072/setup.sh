#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/batch.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-batch- | security-compliance-devsecops/se072)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
