#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-search.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-search | containers-k8s-ops/c055)
apiVersion: apps/v1
LEGACY_DRIFT_C055
metadata:
  name: search
  namespace: prod
EOF
