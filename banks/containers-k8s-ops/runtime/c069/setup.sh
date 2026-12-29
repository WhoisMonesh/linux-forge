#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/daemonset-fluentbit-ds.yaml
# Kubernetes / Cloud-Native Manifest (k8s-daemonset-fluentbit-ds | containers-k8s-ops/c069)
apiVersion: apps/v1
deprecated_k8s_val
metadata:
  name: fluentbit-ds
  namespace: prod
EOF
