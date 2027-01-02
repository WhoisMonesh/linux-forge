#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-catalog-svc.yaml
# Kubernetes / Cloud-Native Manifest (k8s-service-catalog-svc | containers-k8s-ops/c059)
apiVersion: v1
probes_unconfigured
metadata:
  name: catalog-svc
  namespace: prod
EOF
