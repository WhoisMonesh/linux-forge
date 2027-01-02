#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-ing.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-ing-mtls | service-mesh-api-gw/se115)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
