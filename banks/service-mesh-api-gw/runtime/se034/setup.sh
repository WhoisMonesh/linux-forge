#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-exp.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-exp-ist | service-mesh-api-gw/se034)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: exp
spec:
  hosts: [legacy-se034.invalid]
EOF
