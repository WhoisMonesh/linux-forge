```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-alert.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: alert-strict
spec:
  mtls:
    mode: STRICT
EOF
```
