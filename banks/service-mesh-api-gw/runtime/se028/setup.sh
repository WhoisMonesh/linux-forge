#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-db.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-db-isti | service-mesh-api-gw/se028)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: db
spec:
  hosts: [legacy-se028.invalid]
EOF
