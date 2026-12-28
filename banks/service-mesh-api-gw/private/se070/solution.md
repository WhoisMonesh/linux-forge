```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-auto.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: auto-strict
spec:
  mtls:
    mode: STRICT
EOF
```
