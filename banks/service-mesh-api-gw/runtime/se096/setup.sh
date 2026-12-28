#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-exp.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-exp-mtls | service-mesh-api-gw/se096)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE096
spec:
  mtls:
    mode: STRICT
EOF
