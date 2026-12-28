#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-grpc.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-grpc-is | service-mesh-api-gw/se045)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: grpc
spec:
  hosts: [legacy-se045.invalid]
EOF
