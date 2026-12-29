#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-calc.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-calc-mtl | service-mesh-api-gw/se078)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  deprecated_mesh_val
spec:
  mtls:
    mode: STRICT
EOF
