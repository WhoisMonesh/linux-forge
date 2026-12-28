#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-payments.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-payments | containers-k8s-ops/c051)
apiVersion: apps/v1
LEGACY_DRIFT_C051
metadata:
  name: payments
  namespace: prod
EOF
