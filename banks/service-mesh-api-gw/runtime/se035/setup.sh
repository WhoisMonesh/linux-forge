#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fed.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-fed-ist | service-mesh-api-gw/se035)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fed
spec:
  hosts: [legacy-se035.invalid]
EOF
