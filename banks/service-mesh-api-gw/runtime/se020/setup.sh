#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-chat.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-chat-is | service-mesh-api-gw/se020)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: chat
spec:
  hosts: [legacy-se020.invalid]
EOF
