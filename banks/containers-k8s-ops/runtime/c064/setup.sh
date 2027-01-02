#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-api-keys.yaml
# Kubernetes / Cloud-Native Manifest (k8s-secret-api-keys | containers-k8s-ops/c064)
apiVersion: v1
probes_unconfigured
metadata:
  name: api-keys
  namespace: prod
EOF
