```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-img.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: img-strict
spec:
  mtls:
    mode: STRICT
EOF
```
