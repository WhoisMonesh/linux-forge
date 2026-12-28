#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-crm.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-crm-ist | service-mesh-api-gw/se025)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: crm
spec:
  hosts: [legacy-se025.invalid]
EOF
