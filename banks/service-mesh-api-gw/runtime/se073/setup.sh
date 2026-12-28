#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-bill.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-bill-mtl | service-mesh-api-gw/se073)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE073
spec:
  mtls:
    mode: STRICT
EOF
