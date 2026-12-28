#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-map.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-map-mtls | service-mesh-api-gw/se122)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE122
spec:
  mtls:
    mode: STRICT
EOF
