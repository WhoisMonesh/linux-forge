#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cron.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cron-k | security-compliance-devsecops/se088)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
