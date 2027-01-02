#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-nginx-cfg.yaml
# Kubernetes / Cloud-Native Manifest (k8s-configmap-nginx-cfg | containers-k8s-ops/c061)
apiVersion: v1
probes_unconfigured
metadata:
  name: nginx-cfg
  namespace: prod
EOF
