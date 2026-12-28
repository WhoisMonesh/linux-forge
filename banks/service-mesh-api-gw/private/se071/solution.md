```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-bak.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: bak-strict
spec:
  mtls:
    mode: STRICT
EOF
```
