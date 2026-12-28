#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cert.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cert-is | service-mesh-api-gw/se019)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cert
spec:
  hosts: [legacy-se019.invalid]
EOF
