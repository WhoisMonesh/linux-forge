#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/persistentvolumeclaim-data-pvc.yaml
# Kubernetes / Cloud-Native Manifest (k8s-persistentvolumeclaim-da | containers-k8s-ops/c080)
apiVersion: v1
deprecated_k8s_val
metadata:
  name: data-pvc
  namespace: prod
EOF
