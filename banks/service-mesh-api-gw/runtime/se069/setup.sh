#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-auth.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-auth-mtl | service-mesh-api-gw/se069)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE069
spec:
  mtls:
    mode: STRICT
EOF
