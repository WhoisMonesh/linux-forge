#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bill.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-bill-is | service-mesh-api-gw/se011)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bill
spec:
  hosts: [legacy-se011.invalid]
EOF
