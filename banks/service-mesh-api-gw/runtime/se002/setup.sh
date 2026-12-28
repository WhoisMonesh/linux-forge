#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-adm.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-adm-ist | service-mesh-api-gw/se002)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: adm
spec:
  hosts: [legacy-se002.invalid]
EOF
