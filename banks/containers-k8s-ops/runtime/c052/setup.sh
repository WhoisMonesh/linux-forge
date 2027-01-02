#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-orders.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-orders | containers-k8s-ops/c052)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: orders
  namespace: prod
EOF
