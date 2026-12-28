#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cert.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cert-mtl | service-mesh-api-gw/se081)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE081
spec:
  mtls:
    mode: STRICT
EOF
