```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-edge.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: edge-strict
spec:
  mtls:
    mode: STRICT
EOF
```
