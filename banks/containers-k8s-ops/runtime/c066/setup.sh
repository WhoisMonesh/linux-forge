#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-postgres-ss.yaml
# Kubernetes / Cloud-Native Manifest (k8s-statefulset-postgres-ss | containers-k8s-ops/c066)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: postgres-ss
  namespace: prod
EOF
