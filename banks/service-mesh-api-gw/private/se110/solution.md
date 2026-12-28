```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-hook.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: hook-strict
spec:
  mtls:
    mode: STRICT
EOF
```
