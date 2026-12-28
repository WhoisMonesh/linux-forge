#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cdn.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cdn-ist | service-mesh-api-gw/se018)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cdn
spec:
  hosts: [legacy-se018.invalid]
EOF
