#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-geo.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-geo-mtls | service-mesh-api-gw/se104)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
