#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-file.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-file-mtl | service-mesh-api-gw/se098)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE098
spec:
  mtls:
    mode: STRICT
EOF
