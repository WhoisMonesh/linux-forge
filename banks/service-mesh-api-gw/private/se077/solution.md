```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cache.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cache-strict
spec:
  mtls:
    mode: STRICT
EOF
```
