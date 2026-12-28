```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-gw.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: gw-strict
spec:
  mtls:
    mode: STRICT
EOF
```
