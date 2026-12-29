#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/job.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-job-ky | security-compliance-devsecops/se117)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
