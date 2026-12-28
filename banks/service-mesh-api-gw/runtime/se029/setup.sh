#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-dns.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-dns-ist | service-mesh-api-gw/se029)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: dns
spec:
  hosts: [legacy-se029.invalid]
EOF
