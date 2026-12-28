#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fin.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-fin-ist | service-mesh-api-gw/se037)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fin
spec:
  hosts: [legacy-se037.invalid]
EOF
