#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/serviceaccount-ci-bot.yaml
# Kubernetes / Cloud-Native Manifest (k8s-serviceaccount-ci-bot | containers-k8s-ops/c075)
apiVersion: v1
deprecated_k8s_val
metadata:
  name: ci-bot
  namespace: prod
EOF
