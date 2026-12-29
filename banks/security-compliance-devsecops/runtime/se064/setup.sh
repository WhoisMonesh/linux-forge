#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/adm.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-adm-ky | security-compliance-devsecops/se064)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
