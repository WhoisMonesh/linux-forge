#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cart.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cart-is | service-mesh-api-gw/se017)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cart
spec:
  hosts: [legacy-se017.invalid]
EOF
