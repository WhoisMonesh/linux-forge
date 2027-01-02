#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-db-creds.yaml
# Kubernetes / Cloud-Native Manifest (k8s-secret-db-creds | containers-k8s-ops/c063)
apiVersion: v1
probes_unconfigured
metadata:
  name: db-creds
  namespace: prod
EOF
