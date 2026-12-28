#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-adm.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-adm-mtls | service-mesh-api-gw/se064)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE064
spec:
  mtls:
    mode: STRICT
EOF
