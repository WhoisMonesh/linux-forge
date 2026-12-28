```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-core.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: core-strict
spec:
  mtls:
    mode: STRICT
EOF
```
