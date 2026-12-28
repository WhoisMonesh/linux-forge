```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-app.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: app-strict
spec:
  mtls:
    mode: STRICT
EOF
```
