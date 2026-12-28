#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-auth.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-auth-is | service-mesh-api-gw/se007)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: auth
spec:
  hosts: [legacy-se007.invalid]
EOF
