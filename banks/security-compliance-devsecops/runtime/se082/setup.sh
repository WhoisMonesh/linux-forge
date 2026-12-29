#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/chat.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-chat-k | security-compliance-devsecops/se082)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
