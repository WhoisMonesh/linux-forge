```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-evt.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: evt-strict
spec:
  mtls:
    mode: STRICT
EOF
```
