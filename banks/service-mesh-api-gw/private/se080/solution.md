```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cdn.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cdn-strict
spec:
  mtls:
    mode: STRICT
EOF
```
