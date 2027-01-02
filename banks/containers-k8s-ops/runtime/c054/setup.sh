#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-auth.yaml
# Kubernetes / Cloud-Native Manifest (k8s-deployment-auth | containers-k8s-ops/c054)
apiVersion: apps/v1
probes_unconfigured
metadata:
  name: auth
  namespace: prod
EOF
