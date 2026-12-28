#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-gql.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-gql-mtls | service-mesh-api-gw/se106)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE106
spec:
  mtls:
    mode: STRICT
EOF
