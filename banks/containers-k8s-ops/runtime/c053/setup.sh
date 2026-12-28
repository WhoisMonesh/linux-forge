#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-catalog.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-catalog | containers-k8s-ops/c053)
apiVersion: apps/v1
LEGACY_DRIFT_C053
metadata:
  name: catalog
  namespace: prod
EOF
