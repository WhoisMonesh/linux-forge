```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-geo.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: geo-strict
spec:
  mtls:
    mode: STRICT
EOF
```
