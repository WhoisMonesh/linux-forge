#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-redis-ss.yaml
# Kubernetes / Cloud-Native Manifest (k8s-statefulset-redis-ss | containers-k8s-ops/c067)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: redis-ss
  namespace: prod
EOF
