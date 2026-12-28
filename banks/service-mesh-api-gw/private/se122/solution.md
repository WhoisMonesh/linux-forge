```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-map.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: map-strict
spec:
  mtls:
    mode: STRICT
EOF
```
