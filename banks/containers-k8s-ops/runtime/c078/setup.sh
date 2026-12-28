#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/horizontalpodautoscaler-api-hpa.yaml
# Kubernetes / Cloud-Native Manifest (k8s-horizontalpodautoscaler- | containers-k8s-ops/c078)
apiVersion: autoscaling/v2
LEGACY_DRIFT_C078
metadata:
  name: api-hpa
  namespace: prod
EOF
