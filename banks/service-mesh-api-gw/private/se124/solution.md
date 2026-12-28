```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-meta.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: meta-strict
spec:
  mtls:
    mode: STRICT
EOF
```
