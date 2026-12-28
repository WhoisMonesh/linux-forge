#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-tls-cert.yaml
# Kubernetes / Cloud-Native Manifest (k8s-secret-tls-cert | containers-k8s-ops/c065)
apiVersion: v1
LEGACY_DRIFT_C065
metadata:
  name: tls-cert
  namespace: prod
EOF
