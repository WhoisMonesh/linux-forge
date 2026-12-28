```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-fw.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: fw-strict
spec:
  mtls:
    mode: STRICT
EOF
```
