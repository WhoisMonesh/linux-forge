```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-bus.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: bus-strict
spec:
  mtls:
    mode: STRICT
EOF
```
