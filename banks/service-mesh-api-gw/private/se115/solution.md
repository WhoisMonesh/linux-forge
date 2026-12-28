```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-ing.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: ing-strict
spec:
  mtls:
    mode: STRICT
EOF
```
