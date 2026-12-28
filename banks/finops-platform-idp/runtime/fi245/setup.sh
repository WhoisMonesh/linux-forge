#!/usr/bin/env bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/mail.yaml
# Kubernetes / Cloud-Native Manifest (karpenter-nodepool-mail-karp | finops-platform-idp/fi245)
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  LEGACY_DRIFT_FI245
spec:
  limits:
    cpu: "100"
EOF
