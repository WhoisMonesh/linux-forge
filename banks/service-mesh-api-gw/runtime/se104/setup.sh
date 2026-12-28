#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-geo.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-geo-mtls | service-mesh-api-gw/se104)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE104
spec:
  mtls:
    mode: STRICT
EOF
