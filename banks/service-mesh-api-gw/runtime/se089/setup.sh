#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-data.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-data-mtl | service-mesh-api-gw/se089)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE089
spec:
  mtls:
    mode: STRICT
EOF
