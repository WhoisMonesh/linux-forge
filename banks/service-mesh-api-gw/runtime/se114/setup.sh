#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-img.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-img-mtls | service-mesh-api-gw/se114)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
