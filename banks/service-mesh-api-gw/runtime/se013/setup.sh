#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-boot.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-boot-is | service-mesh-api-gw/se013)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: boot
spec:
  hosts: [legacy-se013.invalid]
EOF
