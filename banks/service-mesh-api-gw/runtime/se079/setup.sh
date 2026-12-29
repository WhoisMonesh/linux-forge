#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cart.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cart-mtl | service-mesh-api-gw/se079)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  deprecated_mesh_val
spec:
  mtls:
    mode: STRICT
EOF
