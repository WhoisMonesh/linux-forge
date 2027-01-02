#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-kafka-ss.yaml
# Kubernetes / Cloud-Native Manifest (k8s-statefulset-kafka-ss | containers-k8s-ops/c068)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: kafka-ss
  namespace: prod
EOF
