```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-fin.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: fin-strict
spec:
  mtls:
    mode: STRICT
EOF
```
