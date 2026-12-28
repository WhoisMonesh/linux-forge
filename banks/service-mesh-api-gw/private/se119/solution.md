```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-kiosk.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: kiosk-strict
spec:
  mtls:
    mode: STRICT
EOF
```
