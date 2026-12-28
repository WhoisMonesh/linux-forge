#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-gql.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-gql-ist | service-mesh-api-gw/se044)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: gql
spec:
  hosts: [legacy-se044.invalid]
EOF
