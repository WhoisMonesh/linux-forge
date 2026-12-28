#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-arch.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-arch-mtl | service-mesh-api-gw/se068)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE068
spec:
  mtls:
    mode: STRICT
EOF
