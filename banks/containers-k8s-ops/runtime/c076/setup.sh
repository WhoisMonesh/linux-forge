#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/role-pod-reader.yaml
# Kubernetes / Cloud-Native Manifest (k8s-role-pod-reader | containers-k8s-ops/c076)
apiVersion: rbac.authorization.k8s.io/v1
probes_unconfigured
metadata:
  name: pod-reader
  namespace: prod
EOF
