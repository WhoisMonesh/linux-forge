```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-data.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: data-strict
spec:
  mtls:
    mode: STRICT
EOF
```
