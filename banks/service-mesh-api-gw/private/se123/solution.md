```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-mesh.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: mesh-strict
spec:
  mtls:
    mode: STRICT
EOF
```
