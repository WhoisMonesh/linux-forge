#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/networkpolicy-allow-web.yaml
# Kubernetes / Cloud-Native Manifest (k8s-networkpolicy-allow-web | containers-k8s-ops/c074)
apiVersion: networking.k8s.io/v1
probes_unconfigured
metadata:
  name: allow-web
  namespace: prod
EOF
