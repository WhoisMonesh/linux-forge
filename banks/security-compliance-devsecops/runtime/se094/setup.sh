#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/etl.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-etl-ky | security-compliance-devsecops/se094)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
