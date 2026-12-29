#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/daemonset-node-exp-ds.yaml
# Kubernetes / Cloud-Native Manifest (k8s-daemonset-node-exp-ds | containers-k8s-ops/c070)
apiVersion: apps/v1
deprecated_k8s_val
metadata:
  name: node-exp-ds
  namespace: prod
EOF
