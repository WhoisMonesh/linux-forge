#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-app-cfg.yaml
# Kubernetes / Cloud-Native Manifest (k8s-configmap-app-cfg | containers-k8s-ops/c060)
apiVersion: v1
LEGACY_DRIFT_C060
metadata:
  name: app-cfg
  namespace: prod
EOF
