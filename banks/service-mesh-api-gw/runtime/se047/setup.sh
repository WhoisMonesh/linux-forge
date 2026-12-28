#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ha.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-ha-isti | service-mesh-api-gw/se047)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ha
spec:
  hosts: [legacy-se047.invalid]
EOF
