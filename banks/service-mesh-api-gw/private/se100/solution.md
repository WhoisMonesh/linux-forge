```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-flag.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: flag-strict
spec:
  mtls:
    mode: STRICT
EOF
```
