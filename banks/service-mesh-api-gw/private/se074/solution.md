```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-blob.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: blob-strict
spec:
  mtls:
    mode: STRICT
EOF
```
