#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/rolebinding-bind-reader.yaml
# Kubernetes / Cloud-Native Manifest (k8s-rolebinding-bind-reader | containers-k8s-ops/c077)
apiVersion: rbac.authorization.k8s.io/v1
probes_unconfigured
metadata:
  name: bind-reader
  namespace: prod
EOF
