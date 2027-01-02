#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-gateway.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-gateway | containers-k8s-ops/c056)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: gateway
  namespace: prod
EOF
