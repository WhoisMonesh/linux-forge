#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/networkpolicy-deny-all.yaml
# Kubernetes / Cloud-Native Manifest (k8s-networkpolicy-deny-all | containers-k8s-ops/c073)
apiVersion: networking.k8s.io/v1
deprecated_k8s_val
metadata:
  name: deny-all
  namespace: prod
EOF
