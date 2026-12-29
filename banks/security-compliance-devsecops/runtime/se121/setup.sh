#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/mail.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-mail-k | security-compliance-devsecops/se121)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
