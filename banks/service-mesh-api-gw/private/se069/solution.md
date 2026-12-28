```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-auth.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: auth-strict
spec:
  mtls:
    mode: STRICT
EOF
```
