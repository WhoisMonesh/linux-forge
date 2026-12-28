```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-idx.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: idx-strict
spec:
  mtls:
    mode: STRICT
EOF
```
