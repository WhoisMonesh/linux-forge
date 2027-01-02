#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-payments-svc.yaml
# Kubernetes / Cloud-Native Manifest (k8s-service-payments-svc | containers-k8s-ops/c057)
apiVersion: v1
probes_unconfigured
metadata:
  name: payments-svc
  namespace: prod
EOF
