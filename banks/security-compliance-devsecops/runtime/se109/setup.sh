#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/ha.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-ha-kyv | security-compliance-devsecops/se109)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
