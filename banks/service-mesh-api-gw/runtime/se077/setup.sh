#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cache.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cache-mt | service-mesh-api-gw/se077)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE077
spec:
  mtls:
    mode: STRICT
EOF
