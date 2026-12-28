```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-file.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: file-strict
spec:
  mtls:
    mode: STRICT
EOF
```
