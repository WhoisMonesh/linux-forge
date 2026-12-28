#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-orders-svc.yaml
# Kubernetes / Cloud-Native Manifest (k8s-service-orders-svc | containers-k8s-ops/c058)
apiVersion: v1
LEGACY_DRIFT_C058
metadata:
  name: orders-svc
  namespace: prod
EOF
