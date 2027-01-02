#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-env-cfg.yaml
# Kubernetes / Cloud-Native Manifest (k8s-configmap-env-cfg | containers-k8s-ops/c062)
apiVersion: v1
probes_unconfigured
metadata:
  name: env-cfg
  namespace: prod
EOF
