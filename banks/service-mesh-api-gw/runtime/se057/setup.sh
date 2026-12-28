#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-kiosk.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-kiosk-i | service-mesh-api-gw/se057)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: kiosk
spec:
  hosts: [legacy-se057.invalid]
EOF
