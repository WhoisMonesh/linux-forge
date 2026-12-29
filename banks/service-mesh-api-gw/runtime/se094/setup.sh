#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-etl.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-etl-mtls | service-mesh-api-gw/se094)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  deprecated_mesh_val
spec:
  mtls:
    mode: STRICT
EOF
