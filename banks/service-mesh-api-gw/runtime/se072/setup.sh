#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-batch.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-batch-mt | service-mesh-api-gw/se072)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  deprecated_mesh_val
spec:
  mtls:
    mode: STRICT
EOF
