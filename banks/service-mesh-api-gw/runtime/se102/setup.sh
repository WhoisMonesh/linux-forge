#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-form.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-form-mtl | service-mesh-api-gw/se102)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE102
spec:
  mtls:
    mode: STRICT
EOF
