```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-docs.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: docs-strict
spec:
  mtls:
    mode: STRICT
EOF
```
