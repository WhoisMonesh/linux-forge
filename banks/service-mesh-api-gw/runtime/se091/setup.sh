#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-dns.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-dns-mtls | service-mesh-api-gw/se091)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE091
spec:
  mtls:
    mode: STRICT
EOF
